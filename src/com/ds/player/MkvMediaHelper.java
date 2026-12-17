package com.ds.player;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.MediaMetadataRetriever;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.EOFException;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Pattern;

/**
 * Helper for extracting, caching, and exposing embedded MKV/MP4 metadata fields
 * and embedded poster/cover thumbnails for DS Player.
 */
public final class MkvMediaHelper {

    private static final String TAG = "DS.MkvMediaHelper";

    // Bits in LV90;->e ("list.fields.2")
    public static final int BIT_THUMBNAIL = 0x1;
    public static final int BIT_SIZE = 0x2;
    public static final int BIT_DATE = 0x4;
    public static final int BIT_PATH = 0x8;
    public static final int BIT_EXTENSION = 0x10;
    public static final int BIT_PLAYED_TIME = 0x20;
    public static final int BIT_RESOLUTION = 0x40;
    public static final int BIT_FRAME_RATE = 0x80;
    public static final int BIT_DURATION = 0x100;

    public static final int BIT_DIRECTOR = 0x200;
    public static final int BIT_RELEASE_DATE = 0x400;
    public static final int BIT_RUNNING_TIME = 0x800;
    public static final int BIT_LANGUAGE = 0x1000;
    public static final int BIT_BUDGET = 0x2000;
    public static final int BIT_BOX_OFFICE = 0x4000;

    public static final int MASK_CUSTOM_FIELDS =
            BIT_DIRECTOR | BIT_RELEASE_DATE | BIT_RUNNING_TIME
            | BIT_LANGUAGE | BIT_BUDGET | BIT_BOX_OFFICE;

    public static final int MASK_ALL_KNOWN_FIELDS =
            BIT_THUMBNAIL | BIT_SIZE | BIT_DATE | BIT_PATH
            | BIT_EXTENSION | BIT_PLAYED_TIME | BIT_RESOLUTION
            | BIT_FRAME_RATE | BIT_DURATION | MASK_CUSTOM_FIELDS;

    public static final int IDX_DIRECTOR = 0;
    public static final int IDX_RELEASE_DATE = 1;
    public static final int IDX_RUNNING_TIME = 2;
    public static final int IDX_LANGUAGE = 3;
    public static final int IDX_BUDGET = 4;
    public static final int IDX_BOX_OFFICE = 5;
    public static final int CUSTOM_FIELD_COUNT = 6;

    // Resource IDs added to res/values/public.xml
    public static final int STR_DIRECTOR = 0x7f12091c;
    public static final int STR_RELEASE_DATE = 0x7f12091d;
    public static final int STR_RUNNING_TIME = 0x7f12091e;
    public static final int STR_LANGUAGE = 0x7f12091f;
    public static final int STR_BUDGET = 0x7f120920;
    public static final int STR_BOX_OFFICE = 0x7f120921;

    private static final int[] CUSTOM_BITS = {
        BIT_DIRECTOR, BIT_RELEASE_DATE, BIT_RUNNING_TIME,
        BIT_LANGUAGE, BIT_BUDGET, BIT_BOX_OFFICE
    };

    private static final int[] CUSTOM_STR_IDS = {
        STR_DIRECTOR, STR_RELEASE_DATE, STR_RUNNING_TIME,
        STR_LANGUAGE, STR_BUDGET, STR_BOX_OFFICE
    };

    private static final String[] DEFAULT_LABELS = {
        "Director", "Release date", "Running time",
        "Language", "Budget", "Box office"
    };

    private static final int[] GRID_FIELD_BITS = {
        BIT_THUMBNAIL, BIT_DURATION, BIT_EXTENSION,
        BIT_PLAYED_TIME, BIT_RESOLUTION, BIT_FRAME_RATE,
        BIT_PATH, BIT_SIZE, BIT_DATE,
        BIT_DIRECTOR, BIT_RELEASE_DATE, BIT_RUNNING_TIME,
        BIT_LANGUAGE, BIT_BUDGET, BIT_BOX_OFFICE
    };

    // Matroska EBML Element IDs
    private static final long ID_EBML = 0x1A45DFA3L;
    private static final long ID_SEGMENT = 0x18538067L;
    private static final long ID_SEEK_HEAD = 0x114D9B74L;
    private static final long ID_SEEK = 0x4DBBL;
    private static final long ID_SEEK_ID = 0x53ABL;
    private static final long ID_SEEK_POSITION = 0x53ACL;
    private static final long ID_CLUSTER = 0x1F43B675L;
    private static final long ID_ATTACHMENTS = 0x1941A469L;
    private static final long ID_ATTACHED_FILE = 0x61A7L;
    private static final long ID_FILE_NAME = 0x466EL;
    private static final long ID_FILE_MIME_TYPE = 0x4660L;
    private static final long ID_FILE_DATA = 0x465CL;
    private static final long ID_TAGS = 0x1254C367L;
    private static final long ID_TAG = 0x7373L;
    private static final long ID_TARGETS = 0x63C0L;
    private static final long ID_TARGET_TYPE_VALUE = 0x68CAL;
    private static final long ID_TAG_TRACK_UID = 0x63C5L;
    private static final long ID_TAG_EDITION_UID = 0x63C9L;
    private static final long ID_TAG_CHAPTER_UID = 0x63C4L;
    private static final long ID_TAG_ATTACHMENT_UID = 0x63C6L;
    private static final long ID_SIMPLE_TAG = 0x67C8L;
    private static final long ID_TAG_NAME = 0x45A3L;
    private static final long ID_TAG_STRING = 0x4487L;

    private static final long MAX_HEADER_SCAN_BYTES = 8L * 1024L * 1024L;
    private static final long MAX_ATTACHMENT_BYTES = 16L * 1024L * 1024L;
    private static final long MAX_TAGS_BYTES = 4L * 1024L * 1024L;

    private static final Pattern HTML_COMMENT_PATTERN =
            Pattern.compile("<!--.*?-->", Pattern.DOTALL);

    private static volatile Context sAppContext;
    private static volatile MetaDbHelper sDbHelper;
    private static volatile boolean sPreloaded;
    private static volatile Handler sMainHandler;
    private static volatile Method sHaRefreshMethod;

    private static final ConcurrentHashMap<String, CachedEntry> sCache =
            new ConcurrentHashMap<String, CachedEntry>(256);
    private static final Set<String> sInFlight =
            Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    private static volatile ExecutorService sExecutor;

    private MkvMediaHelper() {
    }

    public static final class CachedEntry {
        public final long size;
        public final long mtime;
        public final String[] values; // length 6, entries may be null
        public final boolean hasAny;

        CachedEntry(long size, long mtime, String[] values) {
            this.size = size;
            this.mtime = mtime;
            this.values = values;
            boolean found = false;
            if (values != null) {
                for (int i = 0; i < values.length; i++) {
                    if (values[i] != null && values[i].length() > 0) {
                        found = true;
                        break;
                    }
                }
            }
            this.hasAny = found;
        }
    }

    private static final class MetaDbHelper extends SQLiteOpenHelper {
        private static final String DB_NAME = "ds_mkv_meta.db";
        private static final int DB_VERSION = 1;

        MetaDbHelper(Context context) {
            super(context, DB_NAME, null, DB_VERSION);
        }

        @Override
        public void onCreate(SQLiteDatabase db) {
            db.execSQL("CREATE TABLE IF NOT EXISTS mkv_meta ("
                    + "path TEXT PRIMARY KEY, "
                    + "size INTEGER NOT NULL, "
                    + "mtime INTEGER NOT NULL, "
                    + "director TEXT, "
                    + "release_date TEXT, "
                    + "running_time TEXT, "
                    + "language TEXT, "
                    + "budget TEXT, "
                    + "box_office TEXT)");
        }

        @Override
        public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
            db.execSQL("DROP TABLE IF EXISTS mkv_meta");
            onCreate(db);
        }
    }

    private static final class AttachmentInfo {
        long dataOffset = -1L;
        int dataSize = 0;
        int score = -1;
    }

    private static final class EbmlElement {
        long id;
        long size;
        boolean unknownSize;
        long dataOffset;
        long endOffset;
    }

    private static Handler getMainHandler() {
        Handler h = sMainHandler;
        if (h == null) {
            h = new Handler(Looper.getMainLooper());
            sMainHandler = h;
        }
        return h;
    }

    private static ExecutorService getExecutor() {
        if (sExecutor == null) {
            synchronized (MkvMediaHelper.class) {
                if (sExecutor == null) {
                    sExecutor = Executors.newFixedThreadPool(2);
                }
            }
        }
        return sExecutor;
    }

    private static MetaDbHelper getDbHelper() {
        if (sDbHelper == null && sAppContext != null) {
            synchronized (MkvMediaHelper.class) {
                if (sDbHelper == null && sAppContext != null) {
                    sDbHelper = new MetaDbHelper(sAppContext);
                }
            }
        }
        return sDbHelper;
    }

    /**
     * Called once during App startup after list.fields.2 is loaded.
     * Enables the 6 custom fields once on first launch and clears any stale cached
     * frame-0 thumbnails so embedded cover artwork is picked up cleanly.
     */
    public static int initStartup(final Context context, SharedPreferences prefs, int currentFields) {
        if (context == null) {
            return currentFields;
        }
        sAppContext = context.getApplicationContext();

        int updatedFields = currentFields;
        boolean needsThumbClear = false;
        try {
            if (prefs != null) {
                SharedPreferences.Editor editor = null;
                if (!prefs.getBoolean("ds.fields.custom_v1", false)) {
                    updatedFields = currentFields | MASK_CUSTOM_FIELDS;
                    editor = prefs.edit();
                    editor.putInt("list.fields.2", updatedFields);
                    editor.putBoolean("ds.fields.custom_v1", true);
                }
                if (!prefs.getBoolean("ds.fields.fix_v2", false)) {
                    if (updatedFields == 0) {
                        updatedFields = BIT_THUMBNAIL | BIT_EXTENSION | BIT_RESOLUTION
                                | BIT_DURATION | MASK_CUSTOM_FIELDS;
                    } else {
                        updatedFields = updatedFields | BIT_THUMBNAIL | MASK_CUSTOM_FIELDS;
                    }
                    if (editor == null) {
                        editor = prefs.edit();
                    }
                    editor.putInt("list.fields.2", updatedFields);
                    editor.putBoolean("ds.fields.fix_v2", true);
                }
                if (!prefs.getBoolean("ds.thumb_cache_v2", false)) {
                    needsThumbClear = true;
                    if (editor == null) {
                        editor = prefs.edit();
                    }
                    editor.putBoolean("ds.thumb_cache_v1", true);
                    editor.putBoolean("ds.thumb_cache_v2", true);
                }
                if (editor != null) {
                    editor.apply();
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "initStartup prefs error", t);
        }

        final boolean doClearThumbs = needsThumbClear;
        if (doClearThumbs) {
            clearOldThumbnailCache(sAppContext);
        }
        try {
            getExecutor().execute(new Runnable() {
                @Override
                public void run() {
                    if (doClearThumbs) {
                        resetNoThumbnailInMediaDb();
                    }
                    preloadDatabase();
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "initStartup executor error", t);
        }

        return updatedFields;
    }

    private static void clearOldThumbnailCache(Context context) {
        try {
            File extCache = context.getExternalCacheDir();
            if (extCache != null) {
                deleteDirectoryContents(new File(extCache, "image"));
            }
        } catch (Throwable ignored) {
        }
        try {
            File fallback = new File(Environment.getExternalStorageDirectory(),
                    "Android/data/" + context.getPackageName() + "/cache/image");
            deleteDirectoryContents(fallback);
        } catch (Throwable ignored) {
        }
    }

    private static void resetNoThumbnailInMediaDb() {
        try {
            // Reset NoThumbnail=0 via SW.p().d SQLiteDatabase
            Class<?> swClass = Class.forName("SW");
            Method getInst = swClass.getMethod("p");
            Object swObj = getInst.invoke(null);
            if (swObj != null) {
                Field dbField = swClass.getField("d");
                Object dbObj = dbField.get(swObj);
                if (dbObj instanceof SQLiteDatabase) {
                    ((SQLiteDatabase) dbObj).execSQL(
                            "UPDATE VideoFile SET NoThumbnail=0 WHERE NoThumbnail!=0");
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void deleteDirectoryContents(File dir) {
        if (dir == null || !dir.isDirectory()) {
            return;
        }
        File[] children = dir.listFiles();
        if (children == null) {
            return;
        }
        for (File child : children) {
            if (child.isDirectory()) {
                deleteDirectoryContents(child);
            }
            child.delete();
        }
    }

    private static void preloadDatabase() {
        if (sPreloaded) {
            return;
        }
        MetaDbHelper helper = getDbHelper();
        if (helper == null) {
            return;
        }
        Cursor cursor = null;
        try {
            SQLiteDatabase db = helper.getReadableDatabase();
            cursor = db.rawQuery(
                    "SELECT path, size, mtime, director, release_date, running_time, "
                    + "language, budget, box_office FROM mkv_meta", null);
            while (cursor.moveToNext()) {
                String path = cursor.getString(0);
                long size = cursor.getLong(1);
                long mtime = cursor.getLong(2);
                String[] vals = new String[CUSTOM_FIELD_COUNT];
                for (int i = 0; i < CUSTOM_FIELD_COUNT; i++) {
                    vals[i] = cursor.getString(3 + i);
                }
                if (path != null) {
                    sCache.putIfAbsent(path, new CachedEntry(size, mtime, vals));
                }
            }
            sPreloaded = true;
        } catch (Throwable t) {
            Log.w(TAG, "preloadDatabase failed", t);
        } finally {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static void saveToDatabase(String path, long size, long mtime, String[] vals) {
        MetaDbHelper helper = getDbHelper();
        if (helper == null || path == null || vals == null) {
            return;
        }
        try {
            SQLiteDatabase db = helper.getWritableDatabase();
            Object[] bindArgs = new Object[] {
                path, Long.valueOf(size), Long.valueOf(mtime),
                vals[0], vals[1], vals[2], vals[3], vals[4], vals[5]
            };
            db.execSQL(
                    "INSERT OR REPLACE INTO mkv_meta "
                    + "(path, size, mtime, director, release_date, running_time, "
                    + "language, budget, box_office) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
                    bindArgs);
        } catch (Throwable t) {
            Log.w(TAG, "saveToDatabase failed", t);
        }
    }

    private static CachedEntry readFromDatabase(String path) {
        MetaDbHelper helper = getDbHelper();
        if (helper == null || path == null) {
            return null;
        }
        Cursor cursor = null;
        try {
            SQLiteDatabase db = helper.getReadableDatabase();
            cursor = db.rawQuery(
                    "SELECT size, mtime, director, release_date, running_time, "
                    + "language, budget, box_office FROM mkv_meta WHERE path=?",
                    new String[] { path });
            if (cursor.moveToFirst()) {
                long size = cursor.getLong(0);
                long mtime = cursor.getLong(1);
                String[] vals = new String[CUSTOM_FIELD_COUNT];
                for (int i = 0; i < CUSTOM_FIELD_COUNT; i++) {
                    vals[i] = cursor.getString(2 + i);
                }
                return new CachedEntry(size, mtime, vals);
            }
        } catch (Throwable t) {
            Log.w(TAG, "readFromDatabase failed", t);
        } finally {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable ignored) {
                }
            }
        }
        return null;
    }

    /**
     * Used by k90.smali to populate checked state of all 15 View->Fields items.
     */
    public static int[] buildFieldCheckedArray(int mask) {
        int[] checked = new int[GRID_FIELD_BITS.length];
        for (int i = 0; i < GRID_FIELD_BITS.length; i++) {
            checked[i] = (mask & GRID_FIELD_BITS[i]) != 0 ? 1 : 0;
        }
        return checked;
    }

    /**
     * Used by p90.smali when applying View->Fields selection.
     * Accepts either direct field bitmasks (0x1..0x4000 from Lm90.a / k90.smali)
     * or string resource IDs (0x7f12....) for compatibility.
     */
    public static int accumulateFieldBit(int mask, int idOrBit) {
        if (idOrBit > 0 && (idOrBit & ~MASK_ALL_KNOWN_FIELDS) == 0) {
            return mask | idOrBit;
        }
        switch (idOrBit) {
            case 0x7f12080e: // thumbnail
                return mask | BIT_THUMBNAIL;
            case 0x7f120242: // detail_size
                return mask | BIT_SIZE;
            case 0x7f12022b: // detail_date
                return mask | BIT_DATE;
            case 0x7f120246: // detail_uri
                return mask | BIT_PATH;
            case 0x7f12030e: // file_extension
                return mask | BIT_EXTENSION;
            case 0x7f1208eb: // watch_time
                return mask | BIT_PLAYED_TIME;
            case 0x7f120241: // detail_resolution
                return mask | BIT_RESOLUTION;
            case 0x7f120331: // frame_rate
                return mask | BIT_FRAME_RATE;
            case 0x7f12023f: // detail_playtime
                return mask | BIT_DURATION;
            case STR_DIRECTOR:
                return mask | BIT_DIRECTOR;
            case STR_RELEASE_DATE:
                return mask | BIT_RELEASE_DATE;
            case STR_RUNNING_TIME:
                return mask | BIT_RUNNING_TIME;
            case STR_LANGUAGE:
                return mask | BIT_LANGUAGE;
            case STR_BUDGET:
                return mask | BIT_BUDGET;
            case STR_BOX_OFFICE:
                return mask | BIT_BOX_OFFICE;
            default:
                return mask;
        }
    }

    private static String getLabel(int index) {
        Context ctx = sAppContext;
        if (ctx != null) {
            try {
                return ctx.getString(CUSTOM_STR_IDS[index]);
            } catch (Throwable ignored) {
            }
        }
        return DEFAULT_LABELS[index];
    }

    /**
     * Non-blocking lookup called on UI thread from hA.smali during row binding.
     * Returns array of formatted "Label: Value" chips for enabled non-empty fields,
     * or null immediately while queuing background extraction if uncached.
     */
    public static String[] getChipStringsForList(
            final String path, final int fieldsMask, final Object hAEntry) {
        if (path == null || (fieldsMask & MASK_CUSTOM_FIELDS) == 0) {
            return null;
        }
        if (!isSupportedMetadataFile(path)) {
            return null;
        }

        CachedEntry entry = sCache.get(path);
        if (entry != null) {
            if (!entry.hasAny) {
                return null;
            }
            String[] out = new String[CUSTOM_FIELD_COUNT];
            int count = 0;
            for (int i = 0; i < CUSTOM_FIELD_COUNT; i++) {
                if ((fieldsMask & CUSTOM_BITS[i]) != 0) {
                    String val = entry.values[i];
                    if (val != null && val.length() > 0) {
                        out[count++] = getLabel(i) + ": " + val;
                    }
                }
            }
            if (count == 0) {
                return null;
            }
            if (count == CUSTOM_FIELD_COUNT) {
                return out;
            }
            return Arrays.copyOf(out, count);
        }

        if (sInFlight.add(path)) {
            try {
                getExecutor().execute(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            CachedEntry loaded = loadAndCacheMetadata(path, false);
                            if (loaded != null && loaded.hasAny && hAEntry != null) {
                                notifyEntryUpdated(hAEntry);
                            }
                        } finally {
                            sInFlight.remove(path);
                        }
                    }
                });
            } catch (Throwable t) {
                sInFlight.remove(path);
            }
        }
        return null;
    }

    private static void notifyEntryUpdated(final Object hAEntry) {
        try {
            getMainHandler().post(new Runnable() {
                @Override
                public void run() {
                    try {
                        Method m = sHaRefreshMethod;
                        if (m == null) {
                            m = hAEntry.getClass().getMethod("K");
                            sHaRefreshMethod = m;
                        }
                        m.invoke(hAEntry);
                    } catch (Throwable ignored) {
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /**
     * Called from background heavy loader (FX$c.smali) to eagerly parse and cache metadata.
     */
    public static void preloadMetadataForPath(String path) {
        if (path != null && isSupportedMetadataFile(path)) {
            loadAndCacheMetadata(path, false);
        }
    }

    /**
     * Called from Properties dialog (Tv.smali) to obtain metadata for Media Properties.
     * Returns array of length 6 or null if none.
     */
    public static String[] getMetadataForProperties(String path) {
        if (path == null || !isSupportedMetadataFile(path)) {
            return null;
        }
        CachedEntry entry = sCache.get(path);
        if (entry == null) {
            entry = loadAndCacheMetadata(path, false);
        }
        if (entry == null || !entry.hasAny) {
            return null;
        }
        return entry.values;
    }

    public static CachedEntry loadAndCacheMetadata(String path, boolean forceReparse) {
        if (path == null || path.length() == 0) {
            return null;
        }
        File file = new File(path);
        if (!file.isFile() || !file.canRead()) {
            return null;
        }
        long size = file.length();
        long mtime = file.lastModified();

        if (!forceReparse) {
            CachedEntry mem = sCache.get(path);
            if (mem != null && mem.size == size && mem.mtime == mtime) {
                return mem;
            }
            CachedEntry dbEntry = readFromDatabase(path);
            if (dbEntry != null && dbEntry.size == size && dbEntry.mtime == mtime) {
                sCache.put(path, dbEntry);
                return dbEntry;
            }
        }

        String[] vals = parseMetadataFromFile(file);
        CachedEntry fresh = new CachedEntry(size, mtime, vals);
        sCache.put(path, fresh);
        saveToDatabase(path, size, mtime, vals);
        return fresh;
    }

    private static boolean isSupportedMetadataFile(String path) {
        String lower = path.toLowerCase(Locale.US);
        return lower.endsWith(".mkv")
                || lower.endsWith(".mka")
                || lower.endsWith(".mk3d")
                || lower.endsWith(".webm")
                || lower.endsWith(".mp4")
                || lower.endsWith(".m4v")
                || lower.endsWith(".mov");
    }

    private static boolean isMatroskaExtension(String path) {
        String lower = path.toLowerCase(Locale.US);
        return lower.endsWith(".mkv")
                || lower.endsWith(".mka")
                || lower.endsWith(".mk3d")
                || lower.endsWith(".webm");
    }

    /**
     * Overload accepting an android.util.Pair&lt;Integer, Integer&gt; (or null) for UiL helpers.
     */
    public static Bitmap extractEmbeddedCoverBitmap(String path, Object pairOrNull) {
        int w = 0;
        int h = 0;
        if (pairOrNull instanceof android.util.Pair) {
            android.util.Pair<?, ?> pair = (android.util.Pair<?, ?>) pairOrNull;
            if (pair.first instanceof Integer && pair.second instanceof Integer) {
                w = ((Integer) pair.first).intValue();
                h = ((Integer) pair.second).intValue();
            }
        }
        return extractEmbeddedCoverBitmap(path, w, h);
    }

    /**
     * Extracts embedded poster/cover art from MKV Attachments (cover.jpg/cover.png/etc.)
     * or MP4/general containers via MediaMetadataRetriever. Returns null if none present.
     */
    public static Bitmap extractEmbeddedCoverBitmap(String path, int reqWidth, int reqHeight) {
        if (path == null || path.length() == 0) {
            return null;
        }
        File file = new File(path);
        if (!file.isFile() || !file.canRead()) {
            return null;
        }

        byte[] imageBytes = null;
        if (isMatroskaExtension(path) || hasEbmlMagic(file)) {
            imageBytes = extractMatroskaCoverBytes(file);
        }

        if (imageBytes != null && imageBytes.length > 0) {
            Bitmap bmp = decodeSampledBitmap(imageBytes, reqWidth, reqHeight);
            if (bmp != null) {
                return bmp;
            }
        }

        // Fallback for MP4/M4V/etc. using MediaMetadataRetriever embedded picture
        if (!isMatroskaExtension(path)) {
            MediaMetadataRetriever mmr = null;
            try {
                mmr = new MediaMetadataRetriever();
                mmr.setDataSource(path);
                byte[] pic = mmr.getEmbeddedPicture();
                if (pic != null && pic.length > 0) {
                    return decodeSampledBitmap(pic, reqWidth, reqHeight);
                }
            } catch (Throwable ignored) {
            } finally {
                if (mmr != null) {
                    try {
                        mmr.release();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }

        return null;
    }

    private static boolean hasEbmlMagic(File file) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            if (raf.length() < 4) {
                return false;
            }
            int b0 = raf.read();
            int b1 = raf.read();
            int b2 = raf.read();
            int b3 = raf.read();
            return b0 == 0x1A && b1 == 0x45 && b2 == 0xDF && b3 == 0xA3;
        } catch (Throwable ignored) {
            return false;
        } finally {
            closeQuietly(raf);
        }
    }

    private static Bitmap decodeSampledBitmap(byte[] data, int reqWidth, int reqHeight) {
        try {
            int maxDim = Math.max(reqWidth, reqHeight);
            if (maxDim <= 0) {
                maxDim = 512;
            }
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, opts);
            if (opts.outWidth <= 0 || opts.outHeight <= 0) {
                return null;
            }

            int sample = 1;
            int w = opts.outWidth;
            int h = opts.outHeight;
            while ((w / (sample * 2)) >= maxDim || (h / (sample * 2)) >= maxDim) {
                sample *= 2;
            }

            opts.inJustDecodeBounds = false;
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeByteArray(data, 0, data.length, opts);
        } catch (OutOfMemoryError oom) {
            return null;
        } catch (Throwable t) {
            return null;
        }
    }

    // -------------------------------------------------------------------------
    // Matroska EBML Parser (SeekHead + Attachments + Tags)
    // -------------------------------------------------------------------------

    public static String[] parseMetadataFromFile(File file) {
        String[] result = new String[CUSTOM_FIELD_COUNT];
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            long fileLen = raf.length();
            if (fileLen < 16) {
                return result;
            }

            raf.seek(0);
            EbmlElement ebml = readNextElement(raf, fileLen);
            if (ebml == null || ebml.id != ID_EBML) {
                closeQuietly(raf);
                raf = null;
                if (file.getName().toLowerCase(Locale.US).endsWith(".mp4")
                        || file.getName().toLowerCase(Locale.US).endsWith(".m4v")
                        || file.getName().toLowerCase(Locale.US).endsWith(".mov")) {
                    parseMp4CustomTags(file, result);
                }
                return result;
            }

            long pos = clampEnd(ebml.endOffset, fileLen);
            EbmlElement seg = null;
            for (int i = 0; i < 8 && pos < fileLen; i++) {
                raf.seek(pos);
                EbmlElement el = readNextElement(raf, fileLen);
                if (el == null) {
                    break;
                }
                if (el.id == ID_SEGMENT) {
                    seg = el;
                    break;
                }
                if (el.endOffset <= pos) {
                    break;
                }
                pos = el.endOffset;
            }
            if (seg == null) {
                return result;
            }

            long segDataStart = seg.dataOffset;
            long segEnd = seg.unknownSize ? fileLen : Math.min(fileLen, seg.endOffset);
            Map<Long, Long> seekPositions = new HashMap<Long, Long>();
            Set<Long> visitedSeekHeads = new HashSet<Long>();

            boolean tagsFound = false;
            long scanLimit = Math.min(segEnd, segDataStart + MAX_HEADER_SCAN_BYTES);
            pos = segDataStart;
            for (int i = 0; i < 128 && pos < scanLimit; i++) {
                raf.seek(pos);
                EbmlElement child = readNextElement(raf, segEnd);
                if (child == null) {
                    break;
                }
                if (child.id == ID_CLUSTER) {
                    break;
                }
                if (child.id == ID_SEEK_HEAD) {
                    visitedSeekHeads.add(Long.valueOf(pos));
                    parseSeekHead(raf, child.dataOffset, Math.min(segEnd, child.endOffset), seekPositions);
                } else if (child.id == ID_TAGS) {
                    long tagEnd = Math.min(segEnd, child.endOffset);
                    if (tagEnd - child.dataOffset <= MAX_TAGS_BYTES) {
                        parseTags(raf, child.dataOffset, tagEnd, result);
                        tagsFound = true;
                    }
                }
                if (child.endOffset <= pos || child.unknownSize) {
                    break;
                }
                pos = child.endOffset;
            }

            // Follow SeekHead pointers if Tags was placed after Cluster (e.g., mkvmerge / mkvpropedit at EOF)
            if (!tagsFound) {
                resolveSeekTarget(raf, segDataStart, segEnd, seekPositions, visitedSeekHeads, ID_TAGS, 2);
                Long relPos = seekPositions.get(Long.valueOf(ID_TAGS));
                if (relPos != null) {
                    long absPos = segDataStart + relPos.longValue();
                    if (absPos >= segDataStart && absPos < segEnd) {
                        raf.seek(absPos);
                        EbmlElement tagsEl = readNextElement(raf, segEnd);
                        if (tagsEl != null && tagsEl.id == ID_TAGS) {
                            long tagEnd = Math.min(segEnd, tagsEl.endOffset);
                            if (tagEnd - tagsEl.dataOffset <= MAX_TAGS_BYTES) {
                                parseTags(raf, tagsEl.dataOffset, tagEnd, result);
                            }
                        }
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "parseMetadataFromFile failed: " + file.getName(), t);
        } finally {
            closeQuietly(raf);
        }
        return result;
    }

    public static byte[] extractMatroskaCoverBytes(File file) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            long fileLen = raf.length();
            if (fileLen < 16) {
                return null;
            }
            raf.seek(0);
            EbmlElement ebml = readNextElement(raf, fileLen);
            if (ebml == null || ebml.id != ID_EBML) {
                return null;
            }
            long pos = clampEnd(ebml.endOffset, fileLen);
            EbmlElement seg = null;
            for (int i = 0; i < 8 && pos < fileLen; i++) {
                raf.seek(pos);
                EbmlElement el = readNextElement(raf, fileLen);
                if (el == null) {
                    break;
                }
                if (el.id == ID_SEGMENT) {
                    seg = el;
                    break;
                }
                if (el.endOffset <= pos) {
                    break;
                }
                pos = el.endOffset;
            }
            if (seg == null) {
                return null;
            }

            long segDataStart = seg.dataOffset;
            long segEnd = seg.unknownSize ? fileLen : Math.min(fileLen, seg.endOffset);
            Map<Long, Long> seekPositions = new HashMap<Long, Long>();
            Set<Long> visitedSeekHeads = new HashSet<Long>();

            AttachmentInfo best = new AttachmentInfo();
            boolean attachmentsFound = false;
            long scanLimit = Math.min(segEnd, segDataStart + MAX_HEADER_SCAN_BYTES);
            pos = segDataStart;
            for (int i = 0; i < 128 && pos < scanLimit; i++) {
                raf.seek(pos);
                EbmlElement child = readNextElement(raf, segEnd);
                if (child == null || child.id == ID_CLUSTER) {
                    break;
                }
                if (child.id == ID_SEEK_HEAD) {
                    visitedSeekHeads.add(Long.valueOf(pos));
                    parseSeekHead(raf, child.dataOffset, Math.min(segEnd, child.endOffset), seekPositions);
                } else if (child.id == ID_ATTACHMENTS) {
                    parseAttachments(raf, child.dataOffset, Math.min(segEnd, child.endOffset), best);
                    attachmentsFound = true;
                }
                if (child.endOffset <= pos || child.unknownSize) {
                    break;
                }
                pos = child.endOffset;
            }

            if (!attachmentsFound) {
                resolveSeekTarget(raf, segDataStart, segEnd, seekPositions, visitedSeekHeads, ID_ATTACHMENTS, 2);
                Long relPos = seekPositions.get(Long.valueOf(ID_ATTACHMENTS));
                if (relPos != null) {
                    long absPos = segDataStart + relPos.longValue();
                    if (absPos >= segDataStart && absPos < segEnd) {
                        raf.seek(absPos);
                        EbmlElement attEl = readNextElement(raf, segEnd);
                        if (attEl != null && attEl.id == ID_ATTACHMENTS) {
                            parseAttachments(raf, attEl.dataOffset, Math.min(segEnd, attEl.endOffset), best);
                        }
                    }
                }
            }

            if (best.score > 0 && best.dataOffset > 0 && best.dataSize > 0) {
                byte[] buf = new byte[best.dataSize];
                raf.seek(best.dataOffset);
                raf.readFully(buf);
                return buf;
            }
        } catch (Throwable t) {
            Log.w(TAG, "extractMatroskaCoverBytes failed: " + file.getName(), t);
        } finally {
            closeQuietly(raf);
        }
        return null;
    }

    private static void resolveSeekTarget(
            RandomAccessFile raf,
            long segDataStart,
            long segEnd,
            Map<Long, Long> seekPositions,
            Set<Long> visitedSeekHeads,
            long targetId,
            int maxHops) throws IOException {
        for (int hop = 0; hop < maxHops && !seekPositions.containsKey(Long.valueOf(targetId)); hop++) {
            Long nextSeekRel = seekPositions.remove(Long.valueOf(ID_SEEK_HEAD));
            if (nextSeekRel == null) {
                break;
            }
            long absSeek = segDataStart + nextSeekRel.longValue();
            if (absSeek < segDataStart || absSeek >= segEnd || !visitedSeekHeads.add(Long.valueOf(absSeek))) {
                break;
            }
            raf.seek(absSeek);
            EbmlElement sh = readNextElement(raf, segEnd);
            if (sh == null || sh.id != ID_SEEK_HEAD) {
                break;
            }
            parseSeekHead(raf, sh.dataOffset, Math.min(segEnd, sh.endOffset), seekPositions);
        }
    }

    private static void parseSeekHead(
            RandomAccessFile raf, long start, long end, Map<Long, Long> out) throws IOException {
        long pos = start;
        while (pos < end) {
            raf.seek(pos);
            EbmlElement seek = readNextElement(raf, end);
            if (seek == null) {
                break;
            }
            if (seek.id == ID_SEEK) {
                long subPos = seek.dataOffset;
                long subEnd = Math.min(end, seek.endOffset);
                long seekId = -1L;
                long seekPos = -1L;
                while (subPos < subEnd) {
                    raf.seek(subPos);
                    EbmlElement sub = readNextElement(raf, subEnd);
                    if (sub == null) {
                        break;
                    }
                    if (sub.id == ID_SEEK_ID && sub.size > 0 && sub.size <= 8) {
                        seekId = readUInt(raf, (int) sub.size);
                    } else if (sub.id == ID_SEEK_POSITION && sub.size > 0 && sub.size <= 8) {
                        seekPos = readUInt(raf, (int) sub.size);
                    }
                    if (sub.endOffset <= subPos) {
                        break;
                    }
                    subPos = sub.endOffset;
                }
                if (seekId >= 0 && seekPos >= 0) {
                    // Keep first entry for Tags/Attachments, or latest chained SeekHead
                    if (!out.containsKey(Long.valueOf(seekId))) {
                        out.put(Long.valueOf(seekId), Long.valueOf(seekPos));
                    }
                }
            }
            if (seek.endOffset <= pos) {
                break;
            }
            pos = seek.endOffset;
        }
    }

    private static void parseAttachments(
            RandomAccessFile raf, long start, long end, AttachmentInfo best) throws IOException {
        long pos = start;
        while (pos < end) {
            raf.seek(pos);
            EbmlElement af = readNextElement(raf, end);
            if (af == null) {
                break;
            }
            if (af.id == ID_ATTACHED_FILE) {
                long subPos = af.dataOffset;
                long subEnd = Math.min(end, af.endOffset);
                String fileName = null;
                String mimeType = null;
                long dataOffset = -1L;
                long dataSize = -1L;
                while (subPos < subEnd) {
                    raf.seek(subPos);
                    EbmlElement sub = readNextElement(raf, subEnd);
                    if (sub == null) {
                        break;
                    }
                    if (sub.id == ID_FILE_NAME && sub.size > 0 && sub.size <= 2048) {
                        fileName = readUtf8String(raf, (int) sub.size);
                    } else if (sub.id == ID_FILE_MIME_TYPE && sub.size > 0 && sub.size <= 256) {
                        mimeType = readUtf8String(raf, (int) sub.size);
                    } else if (sub.id == ID_FILE_DATA && sub.size > 0 && sub.size <= MAX_ATTACHMENT_BYTES) {
                        dataOffset = sub.dataOffset;
                        dataSize = sub.size;
                    }
                    if (sub.endOffset <= subPos) {
                        break;
                    }
                    subPos = sub.endOffset;
                }

                if (dataOffset > 0 && dataSize > 0 && dataSize <= MAX_ATTACHMENT_BYTES) {
                    int score = scoreAttachment(fileName, mimeType);
                    if (score > best.score) {
                        best.score = score;
                        best.dataOffset = dataOffset;
                        best.dataSize = (int) dataSize;
                    }
                }
            }
            if (af.endOffset <= pos) {
                break;
            }
            pos = af.endOffset;
        }
    }

    private static int scoreAttachment(String fileName, String mimeType) {
        String name = fileName != null ? fileName.toLowerCase(Locale.US).trim() : "";
        String mime = mimeType != null ? mimeType.toLowerCase(Locale.US).trim() : "";

        boolean isImageMime = mime.startsWith("image/");
        boolean isImageExt = name.endsWith(".jpg")
                || name.endsWith(".jpeg")
                || name.endsWith(".png")
                || name.endsWith(".webp");
        if (!isImageMime && !isImageExt) {
            return -1;
        }

        if (name.startsWith("cover.")) {
            return 100;
        }
        if (name.startsWith("poster.") || name.startsWith("folder.")) {
            return 90;
        }
        if (name.startsWith("small_cover.")) {
            return 75;
        }
        if (name.contains("cover") || name.contains("poster") || name.contains("thumb")) {
            return 70;
        }
        return isImageMime ? 50 : 40;
    }

    private static void parseTags(
            RandomAccessFile raf, long start, long end, String[] out) throws IOException {
        String fallbackReleaseDate = null;
        String fallbackDuration = null;
        long pos = start;
        while (pos < end) {
            raf.seek(pos);
            EbmlElement tag = readNextElement(raf, end);
            if (tag == null) {
                break;
            }
            if (tag.id == ID_TAG) {
                long subPos = tag.dataOffset;
                long subEnd = Math.min(end, tag.endOffset);
                boolean hasEntityUid = false;
                java.util.ArrayList<String[]> pairs = new java.util.ArrayList<String[]>(8);
                while (subPos < subEnd) {
                    raf.seek(subPos);
                    EbmlElement sub = readNextElement(raf, subEnd);
                    if (sub == null) {
                        break;
                    }
                    if (sub.id == ID_TARGETS) {
                        if (parseTargetsHasSpecificUid(raf, sub.dataOffset, Math.min(subEnd, sub.endOffset))) {
                            hasEntityUid = true;
                        }
                    } else if (sub.id == ID_SIMPLE_TAG) {
                        collectSimpleTags(raf, sub.dataOffset, Math.min(subEnd, sub.endOffset), pairs);
                    }
                    if (sub.endOffset <= subPos) {
                        break;
                    }
                    subPos = sub.endOffset;
                }
                if (!hasEntityUid) {
                    for (int p = 0; p < pairs.size(); p++) {
                        String[] pair = pairs.get(p);
                        String normKey = normalizeTagKey(pair[0]);
                        String val = cleanTagValue(pair[1]);
                        if (val.length() > 0) {
                            int idx = mapKeyToFieldIndex(normKey);
                            if (idx >= 0) {
                                if (out[idx] == null) {
                                    out[idx] = val;
                                }
                            } else if ("DATE".equals(normKey)) {
                                if (fallbackReleaseDate == null) {
                                    fallbackReleaseDate = val;
                                }
                            } else if ("DURATION".equals(normKey)) {
                                if (fallbackDuration == null) {
                                    fallbackDuration = val;
                                }
                            }
                        }
                    }
                }
            }
            if (tag.endOffset <= pos) {
                break;
            }
            pos = tag.endOffset;
        }
        if (out[IDX_RELEASE_DATE] == null && fallbackReleaseDate != null) {
            out[IDX_RELEASE_DATE] = fallbackReleaseDate;
        }
        if (out[IDX_RUNNING_TIME] == null && fallbackDuration != null) {
            out[IDX_RUNNING_TIME] = fallbackDuration;
        }
    }

    private static void collectSimpleTags(
            RandomAccessFile raf, long start, long end, java.util.List<String[]> pairs) throws IOException {
        String name = null;
        String value = null;
        long pos = start;
        while (pos < end) {
            raf.seek(pos);
            EbmlElement el = readNextElement(raf, end);
            if (el == null) {
                break;
            }
            if (el.id == ID_TAG_NAME && el.size > 0 && el.size <= 1024) {
                name = readUtf8String(raf, (int) el.size);
            } else if (el.id == ID_TAG_STRING && el.size > 0 && el.size <= 65536) {
                value = readUtf8String(raf, (int) el.size);
            } else if (el.id == ID_SIMPLE_TAG) {
                collectSimpleTags(raf, el.dataOffset, Math.min(end, el.endOffset), pairs);
            }
            if (el.endOffset <= pos) {
                break;
            }
            pos = el.endOffset;
        }
        if (name != null && value != null) {
            pairs.add(new String[] { name, value });
        }
    }

    private static boolean parseTargetsHasSpecificUid(
            RandomAccessFile raf, long start, long end) throws IOException {
        long pos = start;
        while (pos < end) {
            raf.seek(pos);
            EbmlElement el = readNextElement(raf, end);
            if (el == null) {
                break;
            }
            if (el.id == ID_TAG_TRACK_UID
                    || el.id == ID_TAG_CHAPTER_UID
                    || el.id == ID_TAG_ATTACHMENT_UID
                    || el.id == ID_TAG_EDITION_UID) {
                return true;
            }
            if (el.id == ID_TARGET_TYPE_VALUE && el.size > 0 && el.size <= 8) {
                long ttv = readUInt(raf, (int) el.size);
                if (ttv > 0 && ttv < 50) {
                    return true;
                }
            }
            if (el.endOffset <= pos) {
                break;
            }
            pos = el.endOffset;
        }
        return false;
    }

    private static String normalizeTagKey(String rawKey) {
        StringBuilder sb = new StringBuilder(rawKey.length());
        for (int i = 0; i < rawKey.length(); i++) {
            char c = rawKey.charAt(i);
            if (c != '_' && c != '-' && c != ' ') {
                sb.append(Character.toUpperCase(c));
            }
        }
        return sb.toString();
    }

    private static int mapKeyToFieldIndex(String normKey) {
        if ("DIRECTOR".equals(normKey) || "DIRECTORS".equals(normKey) || "DIRECTEDBY".equals(normKey)) {
            return IDX_DIRECTOR;
        }
        if ("RELEASEDATE".equals(normKey) || "DATERELEASED".equals(normKey) || "FIRSTRELEASEDATE".equals(normKey)) {
            return IDX_RELEASE_DATE;
        }
        if ("RUNNINGTIME".equals(normKey) || "RUNTIME".equals(normKey)) {
            return IDX_RUNNING_TIME;
        }
        if ("LANGUAGE".equals(normKey) || "LANGUAGES".equals(normKey)) {
            return IDX_LANGUAGE;
        }
        if ("BUDGET".equals(normKey)) {
            return IDX_BUDGET;
        }
        if ("BOXOFFICE".equals(normKey) || "GROSS".equals(normKey)) {
            return IDX_BOX_OFFICE;
        }
        return -1;
    }

    private static String cleanTagValue(String rawValue) {
        if (rawValue == null) {
            return "";
        }
        String stripped = HTML_COMMENT_PATTERN.matcher(rawValue).replaceAll("");
        return stripped.trim();
    }

    private static EbmlElement readNextElement(RandomAccessFile raf, long limit) throws IOException {
        long start = raf.getFilePointer();
        if (start >= limit) {
            return null;
        }

        // Read Element ID VINT (retains leading marker bit)
        int firstIdByte = raf.read();
        if (firstIdByte < 0) {
            return null;
        }
        int idLen = vintLength(firstIdByte);
        if (idLen <= 0 || idLen > 4 || start + idLen > limit) {
            return null;
        }
        long id = firstIdByte;
        for (int i = 1; i < idLen; i++) {
            int b = raf.read();
            if (b < 0) {
                return null;
            }
            id = (id << 8) | b;
        }

        // Read Element Size VINT (strips leading marker bit)
        long sizePos = raf.getFilePointer();
        if (sizePos >= limit) {
            return null;
        }
        int firstSizeByte = raf.read();
        if (firstSizeByte < 0) {
            return null;
        }
        int sizeLen = vintLength(firstSizeByte);
        if (sizeLen <= 0 || sizeLen > 8 || sizePos + sizeLen > limit) {
            return null;
        }
        int mask = (1 << (8 - sizeLen)) - 1;
        long size = firstSizeByte & mask;
        long allOnes = mask;
        for (int i = 1; i < sizeLen; i++) {
            int b = raf.read();
            if (b < 0) {
                return null;
            }
            size = (size << 8) | b;
            allOnes = (allOnes << 8) | 0xFFL;
        }

        EbmlElement el = new EbmlElement();
        el.id = id;
        el.dataOffset = raf.getFilePointer();
        if (size == allOnes) {
            el.unknownSize = true;
            el.size = limit - el.dataOffset;
            el.endOffset = limit;
        } else {
            el.unknownSize = false;
            el.size = size;
            long end = el.dataOffset + size;
            el.endOffset = (end < el.dataOffset || end > limit) ? limit : end;
        }
        return el;
    }

    private static int vintLength(int firstByte) {
        if (firstByte == 0) {
            return 0;
        }
        int len = 1;
        int probe = 0x80;
        while ((firstByte & probe) == 0 && len <= 8) {
            probe >>>= 1;
            len++;
        }
        return len <= 8 ? len : 0;
    }

    private static long readUInt(RandomAccessFile raf, int len) throws IOException {
        long val = 0;
        for (int i = 0; i < len; i++) {
            int b = raf.read();
            if (b < 0) {
                throw new EOFException();
            }
            val = (val << 8) | b;
        }
        return val;
    }

    private static String readUtf8String(RandomAccessFile raf, int len) throws IOException {
        byte[] buf = new byte[len];
        raf.readFully(buf);
        int end = len;
        while (end > 0 && buf[end - 1] == 0) {
            end--;
        }
        return new String(buf, 0, end, StandardCharsets.UTF_8);
    }

    private static long clampEnd(long end, long fileLen) {
        return end > fileLen ? fileLen : end;
    }

    // -------------------------------------------------------------------------
    // MP4 / M4V freeform iTunes ilst fallback (if future MP4 files embed tags)
    // -------------------------------------------------------------------------

    private static void parseMp4CustomTags(File file, String[] out) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(file, "r");
            long len = raf.length();
            scanMp4BoxForMoov(raf, 0, len, out);
        } catch (Throwable ignored) {
        } finally {
            closeQuietly(raf);
        }
    }

    private static void scanMp4BoxForMoov(
            RandomAccessFile raf, long start, long end, String[] out) throws IOException {
        long pos = start;
        for (int i = 0; i < 64 && pos + 8 <= end; i++) {
            raf.seek(pos);
            long size = raf.readInt() & 0xFFFFFFFFL;
            byte[] typeBytes = new byte[4];
            raf.readFully(typeBytes);
            String type = new String(typeBytes, StandardCharsets.US_ASCII);
            long headerSize = 8;
            if (size == 1 && pos + 16 <= end) {
                size = raf.readLong();
                headerSize = 16;
            } else if (size == 0) {
                size = end - pos;
            }
            if (size < headerSize || pos + size > end) {
                break;
            }
            long boxEnd = pos + size;
            if ("moov".equals(type) || "udta".equals(type)) {
                scanMp4BoxForMoov(raf, pos + headerSize, boxEnd, out);
            } else if ("meta".equals(type)) {
                // FullBox (4 bytes version/flags) before child boxes
                if (pos + headerSize + 4 < boxEnd) {
                    scanMp4BoxForMoov(raf, pos + headerSize + 4, boxEnd, out);
                }
            } else if ("ilst".equals(type)) {
                parseMp4Ilst(raf, pos + headerSize, boxEnd, out);
            }
            pos = boxEnd;
        }
    }

    private static void parseMp4Ilst(
            RandomAccessFile raf, long start, long end, String[] out) throws IOException {
        long pos = start;
        for (int i = 0; i < 256 && pos + 8 <= end; i++) {
            raf.seek(pos);
            long size = raf.readInt() & 0xFFFFFFFFL;
            byte[] typeBytes = new byte[4];
            raf.readFully(typeBytes);
            String type = new String(typeBytes, StandardCharsets.US_ASCII);
            if (size < 8 || pos + size > end) {
                break;
            }
            long boxEnd = pos + size;
            if ("----".equals(type)) {
                parseMp4Freeform(raf, pos + 8, boxEnd, out);
            }
            pos = boxEnd;
        }
    }

    private static void parseMp4Freeform(
            RandomAccessFile raf, long start, long end, String[] out) throws IOException {
        String name = null;
        String value = null;
        long pos = start;
        while (pos + 8 <= end) {
            raf.seek(pos);
            long size = raf.readInt() & 0xFFFFFFFFL;
            byte[] typeBytes = new byte[4];
            raf.readFully(typeBytes);
            String type = new String(typeBytes, StandardCharsets.US_ASCII);
            if (size < 8 || pos + size > end) {
                break;
            }
            long boxEnd = pos + size;
            if ("name".equals(type) && size > 12 && size <= 1024) {
                raf.seek(pos + 12);
                name = readUtf8String(raf, (int) (size - 12));
            } else if ("data".equals(type) && size > 16 && size <= 65536) {
                raf.seek(pos + 16);
                value = readUtf8String(raf, (int) (size - 16));
            }
            pos = boxEnd;
        }
        if (name != null && value != null) {
            String normKey = normalizeTagKey(name);
            String val = cleanTagValue(value);
            int idx = mapKeyToFieldIndex(normKey);
            if (idx >= 0 && val.length() > 0 && out[idx] == null) {
                out[idx] = val;
            }
        }
    }

    private static void closeQuietly(RandomAccessFile raf) {
        if (raf != null) {
            try {
                raf.close();
            } catch (Throwable ignored) {
            }
        }
    }
}
