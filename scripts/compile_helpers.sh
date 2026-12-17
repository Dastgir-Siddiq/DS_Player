#!/usr/bin/env bash
# Compiles DS Player's custom Java helper classes into smali_classes4.
# Environment variables (optional):
#   ANDROID_SDK_ROOT  Path to Android SDK (default: $HOME/Android/Sdk)
#   ANDROID_JAR       Path to android.jar (default: platforms/android-34/android.jar)
#   D8_BIN            Path to d8 (default: build-tools/36.1.0/d8 or newest installed)
#   BAKSMALI_BIN      Path to baksmali binary (default: baksmali in PATH)
#   OUT_SMALI_DIR     Destination smali root (default: $REPO_ROOT/build/smali_classes4)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}"
ANDROID_JAR="${ANDROID_JAR:-$ANDROID_SDK_ROOT/platforms/android-34/android.jar}"
OUT_SMALI_DIR="${OUT_SMALI_DIR:-$REPO_ROOT/build/smali_classes4}"
BAKSMALI_BIN="${BAKSMALI_BIN:-$(command -v baksmali || true)}"

if [[ -z "${D8_BIN:-}" ]]; then
    if [[ -x "$ANDROID_SDK_ROOT/build-tools/36.1.0/d8" ]]; then
        D8_BIN="$ANDROID_SDK_ROOT/build-tools/36.1.0/d8"
    else
        # Pick newest installed build-tools >= 35 if present (34.0.0 d8 fails on JDK 21 nestmates)
        LATEST_BT="$(ls -1 "$ANDROID_SDK_ROOT/build-tools" 2>/dev/null | sort -V | tail -n 1 || true)"
        D8_BIN="$ANDROID_SDK_ROOT/build-tools/$LATEST_BT/d8"
    fi
fi

if [[ ! -f "$ANDROID_JAR" ]]; then
    echo "Error: android.jar not found at '$ANDROID_JAR'" >&2
    exit 1
fi
if [[ ! -x "$D8_BIN" ]]; then
    echo "Error: d8 not found/executable at '$D8_BIN'" >&2
    exit 1
fi
if [[ -z "$BAKSMALI_BIN" || ! -x "$BAKSMALI_BIN" ]]; then
    echo "Error: baksmali not found in PATH (set BAKSMALI_BIN)" >&2
    exit 1
fi

WORK_DIR="$(mktemp -d)"
cleanup() {
    rm -rf "$WORK_DIR"
}
trap cleanup EXIT

mkdir -p "$WORK_DIR/classes" "$WORK_DIR/dex"
rm -rf "$OUT_SMALI_DIR"
mkdir -p "$OUT_SMALI_DIR"

echo "[1/4] Compiling Java helper classes..."
javac --release 8 \
    -cp "$ANDROID_JAR" \
    -d "$WORK_DIR/classes" \
    "$REPO_ROOT"/src/com/ds/player/*.java

mapfile -t CLASS_FILES < <(find "$WORK_DIR/classes" -name '*.class' | sort)
if [[ ${#CLASS_FILES[@]} -eq 0 ]]; then
    echo "Error: no .class files produced" >&2
    exit 1
fi

echo "[2/4] Translating bytecode to DEX with d8..."
"$D8_BIN" \
    --min-api 21 \
    --lib "$ANDROID_JAR" \
    --output "$WORK_DIR/dex" \
    "${CLASS_FILES[@]}"

echo "[3/4] Disassembling DEX into smali..."
"$BAKSMALI_BIN" d "$WORK_DIR/dex/classes.dex" -o "$OUT_SMALI_DIR"

ABOUT_SMALI="$OUT_SMALI_DIR/com/ds/player/AboutPreferenceFragment.smali"
if [[ ! -f "$ABOUT_SMALI" ]]; then
    echo "Error: expected $ABOUT_SMALI not found" >&2
    exit 1
fi

echo "[4/4] Re-targeting AboutPreferenceFragment base class to LwV..."
sed -i 's|Landroid/preference/PreferenceFragment;|LwV;|g' "$ABOUT_SMALI"

if ! grep -q '^.super LwV;' "$ABOUT_SMALI"; then
    echo "Error: failed to patch AboutPreferenceFragment superclass" >&2
    exit 1
fi

echo "Compiled helper smali ready at: $OUT_SMALI_DIR"
