#!/usr/bin/env bash
# Reproducibly builds, aligns, and signs DS Player.apk from the base APK,
# mx_aio.zip codec bundle, Java helper sources, and smali/resource overrides.
#
# Usage:
#   ./scripts/build_apk.sh [base_apk] [codec_zip] [output_apk]
#
# Optional environment variables:
#   ANDROID_SDK_ROOT  Path to Android SDK (default: $HOME/Android/Sdk)
#   ANDROID_JAR       Path to android.jar (default: platforms/android-34/android.jar)
#   KEYSTORE_PATH     Signing keystore (default: $HOME/.android/debug.keystore)
#   KEYSTORE_PASS     Keystore password (default: android)
#   KEY_ALIAS         Keystore key alias (default: androiddebugkey)
#   APKTOOL_BIN       Path to apktool (default: apktool in PATH)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

BASE_APK="${1:-$REPO_ROOT/MX Player Pro.apk}"
CODEC_ZIP="${2:-$REPO_ROOT/mx_aio.zip}"
OUT_APK="${3:-$REPO_ROOT/DS Player.apk}"

ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}"
ANDROID_JAR="${ANDROID_JAR:-$ANDROID_SDK_ROOT/platforms/android-34/android.jar}"
APKTOOL_BIN="${APKTOOL_BIN:-$(command -v apktool || true)}"

LATEST_BT="$(ls -1 "$ANDROID_SDK_ROOT/build-tools" 2>/dev/null | sort -V | tail -n 1 || true)"
ZIPALIGN_BIN="${ZIPALIGN_BIN:-$ANDROID_SDK_ROOT/build-tools/$LATEST_BT/zipalign}"
APKSIGNER_BIN="${APKSIGNER_BIN:-$ANDROID_SDK_ROOT/build-tools/$LATEST_BT/apksigner}"

KEYSTORE_PATH="${KEYSTORE_PATH:-$HOME/.android/debug.keystore}"
KEYSTORE_PASS="${KEYSTORE_PASS:-android}"
KEY_ALIAS="${KEY_ALIAS:-androiddebugkey}"

for required_file in "$BASE_APK" "$CODEC_ZIP" "$ANDROID_JAR" "$KEYSTORE_PATH"; do
    if [[ ! -f "$required_file" ]]; then
        echo "Error: required file not found: '$required_file'" >&2
        exit 1
    fi
done

for required_bin in "$APKTOOL_BIN" "$ZIPALIGN_BIN" "$APKSIGNER_BIN" unzip; do
    if ! command -v "$required_bin" >/dev/null 2>&1; then
        echo "Error: required tool not found/executable: '$required_bin'" >&2
        exit 1
    fi
done

WORK_DIR="$(mktemp -d)"
cleanup() {
    rm -rf "$WORK_DIR"
}
trap cleanup EXIT

FW_DIR="$WORK_DIR/fw"
DECODE_DIR="$WORK_DIR/decoded"
UNSIGNED_APK="$WORK_DIR/unsigned.apk"
ALIGNED_APK="$WORK_DIR/aligned.apk"
OUT_ABS_DIR="$(cd "$(dirname "$OUT_APK")" && pwd)"
OUT_ABS_APK="$OUT_ABS_DIR/$(basename "$OUT_APK")"

mkdir -p "$FW_DIR"

echo "[1/6] Installing android-34 framework for apktool..."
"$APKTOOL_BIN" if "$ANDROID_JAR" -p "$FW_DIR" >/dev/null

echo "[2/6] Decompiling base APK..."
"$APKTOOL_BIN" d -f -p "$FW_DIR" "$BASE_APK" -o "$DECODE_DIR"

echo "[3/6] Applying resource, manifest, and smali overrides..."
# Clean stock $avd_* names replaced by normalized avd_* overrides
rm -f "$DECODE_DIR"/res/drawable/\$avd_*.xml
cp -a "$REPO_ROOT"/overrides/. "$DECODE_DIR"/

echo "[4/6] Embedding custom FFmpeg codecs from $(basename "$CODEC_ZIP")..."
unzip -p "$CODEC_ZIP" "libffmpeg.mx.so.neon64.1.87.0" > "$DECODE_DIR/lib/arm64-v8a/libffmpeg.mx.so"
unzip -p "$CODEC_ZIP" "libffmpeg.mx.so.neon.1.87.0" > "$DECODE_DIR/lib/armeabi-v7a/libffmpeg.mx.so"
if [[ ! -s "$DECODE_DIR/lib/arm64-v8a/libffmpeg.mx.so" || ! -s "$DECODE_DIR/lib/armeabi-v7a/libffmpeg.mx.so" ]]; then
    echo "Error: failed extracting libffmpeg.mx.so from $CODEC_ZIP" >&2
    exit 1
fi

echo "[5/6] Compiling custom Java helpers into smali_classes4..."
OUT_SMALI_DIR="$DECODE_DIR/smali_classes4" \
ANDROID_SDK_ROOT="$ANDROID_SDK_ROOT" \
ANDROID_JAR="$ANDROID_JAR" \
    "$SCRIPT_DIR/compile_helpers.sh"

echo "[6/6] Rebuilding, zipaligning, and signing $OUT_ABS_APK..."
PATH="$(dirname "$APKSIGNER_BIN"):$PATH" "$APKTOOL_BIN" b --use-aapt2 -p "$FW_DIR" "$DECODE_DIR" -o "$UNSIGNED_APK"
"$ZIPALIGN_BIN" -f -p 4 "$UNSIGNED_APK" "$ALIGNED_APK"
"$APKSIGNER_BIN" sign \
    --ks "$KEYSTORE_PATH" \
    --ks-pass "pass:$KEYSTORE_PASS" \
    --ks-key-alias "$KEY_ALIAS" \
    --key-pass "pass:$KEYSTORE_PASS" \
    --out "$OUT_ABS_APK" \
    "$ALIGNED_APK"

"$APKSIGNER_BIN" verify --verbose "$OUT_ABS_APK"
echo "Successfully built: $OUT_ABS_APK"
