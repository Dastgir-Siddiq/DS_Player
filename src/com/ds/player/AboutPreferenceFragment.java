package com.ds.player;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/**
 * Settings -> About preference screen displaying developer credits,
 * GitHub repository link, app version, and GitHub Releases update checker.
 */
public final class AboutPreferenceFragment extends PreferenceFragment {

    public static final String REPO_URL = "https://github.com/Dastgir-Siddiq/DS_Player";
    public static final String RELEASES_PAGE_URL = REPO_URL + "/releases";
    public static final String LATEST_RELEASE_API =
            "https://api.github.com/repos/Dastgir-Siddiq/DS_Player/releases/latest";

    // res/xml/frag_about.xml (registered in res/values/public.xml as 0x7f150020)
    private static final int XML_FRAG_ABOUT = 0x7f150020;

    private volatile boolean checkingUpdate = false;

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        addPreferencesFromResource(XML_FRAG_ABOUT);

        final Activity activity = getActivity();
        final String versionName = getInstalledVersionName(activity);

        Preference versionPref = findPreference("about_app_version");
        if (versionPref != null) {
            versionPref.setSummary("Version " + versionName);
        }

        Preference repoPref = findPreference("about_repository");
        if (repoPref != null) {
            repoPref.setSummary(REPO_URL);
            repoPref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference preference) {
                    openUrl(REPO_URL);
                    return true;
                }
            });
        }

        final Preference updatePref = findPreference("about_check_update");
        if (updatePref != null) {
            updatePref.setSummary("Current version: " + versionName + " (Tap to check for updates)");
            updatePref.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
                @Override
                public boolean onPreferenceClick(Preference preference) {
                    if (!checkingUpdate) {
                        checkForUpdate(updatePref, versionName);
                    }
                    return true;
                }
            });
        }
    }

    private String getInstalledVersionName(Activity activity) {
        if (activity == null) {
            return "1.0.0";
        }
        try {
            PackageInfo pi = activity.getPackageManager()
                    .getPackageInfo(activity.getPackageName(), 0);
            if (pi != null && pi.versionName != null && pi.versionName.length() > 0) {
                return pi.versionName;
            }
        } catch (Throwable ignored) {
        }
        return "1.0.0";
    }

    private void openUrl(String url) {
        Activity activity = getActivity();
        if (activity == null || activity.isFinishing()) {
            return;
        }
        try {
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(intent);
        } catch (Throwable t) {
            Toast.makeText(activity, "Could not open browser: " + url, Toast.LENGTH_LONG).show();
        }
    }

    private void checkForUpdate(final Preference updatePref, final String currentVersion) {
        checkingUpdate = true;
        updatePref.setSummary("Checking GitHub releases...");

        final Handler mainHandler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() {
            @Override
            public void run() {
                HttpURLConnection conn = null;
                int responseCode = -1;
                String errorMessage = null;
                String remoteTag = null;
                String releaseTitle = null;
                String releaseNotes = null;
                String downloadUrl = RELEASES_PAGE_URL;
                boolean hasApkAsset = false;

                try {
                    URL url = new URL(LATEST_RELEASE_API);
                    conn = (HttpURLConnection) url.openConnection();
                    conn.setRequestMethod("GET");
                    conn.setConnectTimeout(8000);
                    conn.setReadTimeout(8000);
                    conn.setRequestProperty("Accept", "application/vnd.github+json");
                    conn.setRequestProperty("User-Agent", "DS-Player/" + currentVersion);

                    responseCode = conn.getResponseCode();
                    if (responseCode == HttpURLConnection.HTTP_OK) {
                        BufferedReader reader = new BufferedReader(
                                new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
                        StringBuilder sb = new StringBuilder();
                        String line;
                        while ((line = reader.readLine()) != null) {
                            sb.append(line);
                        }
                        reader.close();

                        JSONObject json = new JSONObject(sb.toString());
                        remoteTag = json.optString("tag_name", "");
                        releaseTitle = json.optString("name", remoteTag);
                        releaseNotes = json.optString("body", "");
                        String htmlUrl = json.optString("html_url", RELEASES_PAGE_URL);
                        if (htmlUrl != null && htmlUrl.length() > 0) {
                            downloadUrl = htmlUrl;
                        }

                        JSONArray assets = json.optJSONArray("assets");
                        if (assets != null) {
                            for (int i = 0; i < assets.length(); i++) {
                                JSONObject asset = assets.optJSONObject(i);
                                if (asset == null) {
                                    continue;
                                }
                                String assetName = asset.optString("name", "").toLowerCase(Locale.US);
                                String assetUrl = asset.optString("browser_download_url", "");
                                if (assetName.endsWith(".apk") && assetUrl.length() > 0) {
                                    downloadUrl = assetUrl;
                                    hasApkAsset = true;
                                    break;
                                }
                            }
                        }
                    } else if (responseCode != HttpURLConnection.HTTP_NOT_FOUND) {
                        errorMessage = "GitHub returned HTTP " + responseCode;
                    }
                } catch (Throwable t) {
                    errorMessage = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                } finally {
                    if (conn != null) {
                        conn.disconnect();
                    }
                }

                final int finalCode = responseCode;
                final String finalErr = errorMessage;
                final String finalTag = remoteTag;
                final String finalTitle = releaseTitle;
                final String finalNotes = releaseNotes;
                final String finalUrl = downloadUrl;
                final boolean finalHasApk = hasApkAsset;

                mainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        checkingUpdate = false;
                        updatePref.setSummary("Current version: " + currentVersion
                                + " (Tap to check for updates)");

                        Activity activity = getActivity();
                        if (activity == null || activity.isFinishing() || !isAdded()) {
                            return;
                        }

                        showUpdateResultDialog(activity, currentVersion, finalCode,
                                finalErr, finalTag, finalTitle, finalNotes, finalUrl, finalHasApk);
                    }
                });
            }
        }, "DS-UpdateCheck").start();
    }

    private void showUpdateResultDialog(
            Activity activity,
            String currentVersion,
            int responseCode,
            String errorMessage,
            String remoteTag,
            String releaseTitle,
            String releaseNotes,
            final String targetUrl,
            boolean hasApkAsset) {

        AlertDialog.Builder builder = new AlertDialog.Builder(activity);

        if (responseCode == HttpURLConnection.HTTP_NOT_FOUND) {
            builder.setTitle("No Releases Published Yet");
            builder.setMessage("No published releases were found on GitHub yet.\n\n"
                    + "Installed version: " + currentVersion + "\n"
                    + "Repository: " + REPO_URL);
            builder.setPositiveButton("Open GitHub", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialog, int which) {
                    openUrl(RELEASES_PAGE_URL);
                }
            });
            builder.setNegativeButton(android.R.string.ok, null);
        } else if (errorMessage != null) {
            builder.setTitle("Update Check Failed");
            builder.setMessage("Unable to check GitHub Releases right now.\n\nDetails: "
                    + errorMessage);
            builder.setPositiveButton("Open Releases Page", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialog, int which) {
                    openUrl(RELEASES_PAGE_URL);
                }
            });
            builder.setNegativeButton(android.R.string.ok, null);
        } else if (remoteTag != null && compareVersions(remoteTag, currentVersion) > 0) {
            builder.setTitle("Update Available: " + remoteTag);
            StringBuilder msg = new StringBuilder();
            if (releaseTitle != null && releaseTitle.length() > 0 && !releaseTitle.equals(remoteTag)) {
                msg.append(releaseTitle).append("\n\n");
            }
            msg.append("Installed version: ").append(currentVersion).append('\n');
            msg.append("Latest version: ").append(remoteTag);
            if (releaseNotes != null && releaseNotes.trim().length() > 0) {
                String notes = releaseNotes.trim();
                if (notes.length() > 500) {
                    notes = notes.substring(0, 500) + "...";
                }
                msg.append("\n\nRelease notes:\n").append(notes);
            }
            builder.setMessage(msg.toString());
            builder.setPositiveButton(hasApkAsset ? "Download APK" : "View Release",
                    new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            openUrl(targetUrl);
                        }
                    });
            builder.setNegativeButton("Later", null);
        } else {
            builder.setTitle("Up to Date");
            String latestDisplay = (remoteTag != null && remoteTag.length() > 0)
                    ? remoteTag : currentVersion;
            builder.setMessage("DS Player " + currentVersion + " is up to date.\n"
                    + "Latest release: " + latestDisplay);
            builder.setPositiveButton("View Releases", new DialogInterface.OnClickListener() {
                @Override
                public void onClick(DialogInterface dialog, int which) {
                    openUrl(RELEASES_PAGE_URL);
                }
            });
            builder.setNegativeButton(android.R.string.ok, null);
        }

        builder.show();
    }

    /**
     * Compares version strings like "v1.0.1" vs "1.0.0".
     * Returns > 0 if a > b, < 0 if a < b, 0 if equal.
     */
    public static int compareVersions(String a, String b) {
        String ca = normalizeVersion(a);
        String cb = normalizeVersion(b);
        String[] pa = ca.split("\\.");
        String[] pb = cb.split("\\.");
        int maxLen = Math.max(pa.length, pb.length);
        for (int i = 0; i < maxLen; i++) {
            int va = i < pa.length ? parseIntSafe(pa[i]) : 0;
            int vb = i < pb.length ? parseIntSafe(pb[i]) : 0;
            if (va != vb) {
                return va - vb;
            }
        }
        return 0;
    }

    private static String normalizeVersion(String v) {
        if (v == null) {
            return "0";
        }
        v = v.trim();
        if (v.startsWith("v") || v.startsWith("V")) {
            v = v.substring(1);
        }
        int dash = v.indexOf('-');
        if (dash >= 0) {
            v = v.substring(0, dash);
        }
        return v;
    }

    private static int parseIntSafe(String s) {
        try {
            return Integer.parseInt(s.replaceAll("[^0-9]", ""));
        } catch (Throwable ignored) {
            return 0;
        }
    }
}
