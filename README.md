# DS Player

Customized Android video player (`com.ds.player`, Version `1.0.0`) maintained by **Dastgir Siddiq**.

Repository: [https://github.com/Dastgir-Siddiq/DS_Player](https://github.com/Dastgir-Siddiq/DS_Player)

---

## Features

- **Custom Branding & UI**
  - Package ID `com.ds.player`, application label **DS Player**, version `1.0.0` (`versionCode: 2001002584`).
  - Green icon/logo/accent color theme replacing the default blue palette.
  - Help and Legal menu/navigation sections removed.
- **Bundled FFmpeg Codecs**
  - Embeds custom `libffmpeg.mx.so` binaries for `arm64-v8a` and `armeabi-v7a` from `mx_aio.zip` directly inside the APK.
- **Online Subtitles**
  - Supports online OpenSubtitles search and subtitle download out of the box.
- **Custom Film Metadata Fields (`View -> Fields` & `Properties -> Media`)**
  - Adds 6 custom metadata fields alongside the built-in fields in the 5×3 Fields picker and Properties dialog:
    - **Director** (`DIRECTOR`, `DIRECTEDBY`)
    - **Release date** (`RELEASE_DATE`, `DATE_RELEASED`, `FIRST_RELEASE_DATE`)
    - **Running time** (`RUNNING_TIME`, `RUNTIME`)
    - **Language** (`LANGUAGE`, `LANGUAGES`)
    - **Budget** (`BUDGET`)
    - **Box office** (`BOX_OFFICE`, `GROSS`)
  - Fast native Java Matroska EBML (`SeekHead` / `Tags` / `Attachments`) + MP4 fallback parser (`src/com/ds/player/MkvMediaHelper.java`) backed by an SQLite + in-memory cache (`ds_mkv_meta.db`).
- **Embedded MKV Cover/Poster Thumbnails**
  - Extracts attached cover artwork (`cover.jpg`, `poster.*`, `folder.*`, etc.) directly from Matroska `Attachments` so embedded movie posters appear in media lists even without generating frame captures.
- **Settings → About & Self-Update Checker**
  - Dedicated About screen (`src/com/ds/player/AboutPreferenceFragment.java`) displaying app version (`1.0.0`), developer credit (`Dastgir Siddiq`), clickable GitHub repository link, and **Check for updates** querying the GitHub Releases API (`/releases/latest`).

---

## Repository Structure

```text
DS_Player/
├── README.md
├── .gitignore
├── src/com/ds/player/
│   ├── MkvMediaHelper.java          # MKV/MP4 tag + embedded cover parser and cache
│   └── AboutPreferenceFragment.java # Settings -> About & GitHub update checker
├── overrides/
│   ├── AndroidManifest.xml          # Rebranded manifest & About activity setup
│   ├── apktool.yml                  # Version 1.0.0 (2001002584) build metadata
│   ├── assets/                      # Splash logo & assets
│   ├── res/                         # Green icons, layouts, menus, strings, xml/frag_about.xml
│   ├── smali/                       # Targeted smali integration hooks
│   └── smali_classes2/              # File Properties Media-section hook
├── scripts/
│   ├── compile_helpers.sh           # Compiles src/ -> d8 -> baksmali (with LwV superclass fix)
│   ├── build_apk.sh                 # End-to-end reproducible APK builder & apksigner
│   └── tag_mkv_example.sh           # Stream-copy helper to embed MKV tags + cover.jpg
└── tests/
    └── MkvTestMain.java             # Desktop JVM test harness for parser & version comparator
```

---

## Building From Source

Large binary inputs (`MX Player Pro.apk`, `mx_aio.zip`, signed `.apk` artifacts, and local `.keystore` files) are intentionally excluded by `.gitignore`. Place the base APK and codec bundle in the repository root (or pass custom paths as arguments).

### Prerequisites

- **JDK** (`javac` supporting `--release 8`)
- **Android SDK** (`platforms/android-34/android.jar` and `build-tools/36.1.0`+ recommended for `d8`, plus `zipalign` and `apksigner`)
- **`apktool`** (`2.7.0+`)
- **`baksmali`** (`>= 2.5`) and **`unzip`**
- A signing keystore (defaults to `~/.android/debug.keystore`)

### Build Commands

Compile only the Java helper classes to `build/smali_classes4`:

```bash
./scripts/compile_helpers.sh
```

Build, align, and sign the complete `DS Player.apk`:

```bash
./scripts/build_apk.sh [base_apk] [codec_zip] [output_apk]
```

Optional environment variables accepted by `scripts/build_apk.sh`:

- `ANDROID_SDK_ROOT` (default: `$HOME/Android/Sdk`)
- `KEYSTORE_PATH` (default: `$HOME/.android/debug.keystore`)
- `KEYSTORE_PASS` (default: `android`)
- `KEY_ALIAS` (default: `androiddebugkey`)

---

## Embedding Metadata & Posters in MKV Files

DS Player reads standard global Matroska tags (`Tags` → `SimpleTag`) and attached image covers (`Attachments`) from `.mkv` files on your device or phone storage.

Example using `scripts/tag_mkv_example.sh` (requires `ffmpeg` / `ffprobe`):

```bash
./scripts/tag_mkv_example.sh \
  --input "/path/to/Movie.mkv" \
  --director "David Cronenberg" \
  --release-date "2005-09-30" \
  --running-time "96 minutes" \
  --language "English" \
  --budget "$32 million" \
  --box-office "$61.4 million" \
  --cover "/path/to/cover.jpg"
```

---

## Publishing Releases (For In-App Updates)

In **Settings → About → Check for updates**, DS Player queries:

```text
https://api.github.com/repos/Dastgir-Siddiq/DS_Player/releases/latest
```

To enable one-tap updates:

1. Build and sign `DS Player.apk` after bumping `versionCode` / `versionName` in `overrides/apktool.yml`.
2. Create a GitHub Release tagged e.g. `v1.0.0` (matching `versionName` `1.0.0`) or newer (`v1.0.1`).
3. Upload the signed `.apk` as a release asset.
