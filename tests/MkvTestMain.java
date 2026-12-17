import com.ds.player.AboutPreferenceFragment;
import com.ds.player.MkvMediaHelper;

import java.io.File;
import java.util.Arrays;

public class MkvTestMain {
    public static void main(String[] args) throws Exception {
        for (String path : args) {
            File f = new File(path);
            System.out.println("=== FILE: " + f.getName() + " (exists=" + f.isFile() + ") ===");
            long t0 = System.nanoTime();
            String[] tags = MkvMediaHelper.parseMetadataFromFile(f);
            byte[] cover = MkvMediaHelper.extractMatroskaCoverBytes(f);
            long dtMs = (System.nanoTime() - t0) / 1_000_000L;
            System.out.println("  Elapsed: " + dtMs + " ms");
            System.out.println("  Director     : " + tags[MkvMediaHelper.IDX_DIRECTOR]);
            System.out.println("  Release date : " + tags[MkvMediaHelper.IDX_RELEASE_DATE]);
            System.out.println("  Running time : " + tags[MkvMediaHelper.IDX_RUNNING_TIME]);
            System.out.println("  Language     : " + tags[MkvMediaHelper.IDX_LANGUAGE]);
            System.out.println("  Budget       : " + tags[MkvMediaHelper.IDX_BUDGET]);
            System.out.println("  Box office   : " + tags[MkvMediaHelper.IDX_BOX_OFFICE]);
            System.out.println("  IMDb rating  : " + tags[MkvMediaHelper.IDX_IMDB_RATING]);
            System.out.println("  Genre        : " + tags[MkvMediaHelper.IDX_GENRE]);
            System.out.println("  Country      : " + tags[MkvMediaHelper.IDX_COUNTRY]);
            System.out.println("  Cast         : " + tags[MkvMediaHelper.IDX_CAST]);
            System.out.println("  Description  : " + tags[MkvMediaHelper.IDX_DESCRIPTION]);
            System.out.println("  Year         : " + tags[MkvMediaHelper.IDX_YEAR]);
            System.out.println("  Media title  : " + tags[MkvMediaHelper.IDX_MEDIA_TITLE]);
            System.out.println("  Show         : " + tags[MkvMediaHelper.IDX_SHOW]);
            System.out.println("  Season       : " + tags[MkvMediaHelper.IDX_SEASON]);
            System.out.println("  Episode      : " + tags[MkvMediaHelper.IDX_EPISODE]);
            if (cover != null && cover.length >= 4) {
                System.out.printf("  Cover bytes  : %d bytes (magic=%02X %02X %02X %02X)%n",
                        cover.length, cover[0] & 0xFF, cover[1] & 0xFF, cover[2] & 0xFF, cover[3] & 0xFF);
            } else {
                System.out.println("  Cover bytes  : null");
            }
        }
        int[] checked = MkvMediaHelper.buildFieldCheckedArray(MkvMediaHelper.MASK_ALL_KNOWN_FIELDS);
        System.out.println("Checked array (all 25): len=" + checked.length + " " + Arrays.toString(checked));
        if (MkvMediaHelper.getGridFieldBits().length != 25
                || MkvMediaHelper.getGridFieldStringIds().length != 25
                || MkvMediaHelper.getGridFieldIconIds().length != 25) {
            throw new AssertionError("Grid array length mismatch");
        }
        int acc = 0;
        acc = MkvMediaHelper.accumulateFieldBit(acc, MkvMediaHelper.STR_DIRECTOR);
        acc = MkvMediaHelper.accumulateFieldBit(acc, MkvMediaHelper.STR_BOX_OFFICE);
        acc = MkvMediaHelper.accumulateFieldBit(acc, MkvMediaHelper.STR_IMDB_RATING);
        acc = MkvMediaHelper.accumulateFieldBit(acc, MkvMediaHelper.STR_EPISODE);
        System.out.printf("Accumulated bits (resId): 0x%x (expected 0x100c200)%n", acc);
        int bitAcc = 0;
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_THUMBNAIL);
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_DIRECTOR);
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_IMDB_RATING);
        bitAcc = MkvMediaHelper.accumulateFieldBit(bitAcc, MkvMediaHelper.BIT_EPISODE);
        System.out.printf("Accumulated bits (mask): 0x%x (expected 0x1008201)%n", bitAcc);
        if (acc != 0x100c200 || bitAcc != 0x1008201) {
            throw new AssertionError("accumulateFieldBit check failed");
        }
        System.out.println("compareVersions(v1.0.1, 1.0.0) = " + AboutPreferenceFragment.compareVersions("v1.0.1", "1.0.0"));
        System.out.println("compareVersions(v1.0.0, 1.0.0) = " + AboutPreferenceFragment.compareVersions("v1.0.0", "1.0.0"));
    }
}
