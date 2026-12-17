#!/usr/bin/env bash
# Embeds custom DS Player film metadata tags and an optional poster cover image
# into a Matroska (.mkv) file using ffmpeg (stream-copy, no video/audio re-encode).
#
# Supported DS Player global Matroska tag keys:
#   DIRECTOR, RELEASE_DATE, RUNNING_TIME, LANGUAGE, BUDGET, BOX_OFFICE
#
# Usage:
#   ./scripts/tag_mkv_example.sh \
#     --input "/path/to/Movie.mkv" \
#     --output "/path/to/Movie.tagged.mkv" \
#     --director "David Cronenberg" \
#     --release-date "2005-09-30" \
#     --running-time "96 minutes" \
#     --language "English" \
#     --budget "$32 million" \
#     --box-office "$61.4 million" \
#     --cover "/path/to/cover.jpg"

set -euo pipefail

usage() {
    sed -n '2,18p' "$0" | sed 's/^# \{0,1\}//'
    exit "${1:-1}"
}

INPUT=""
OUTPUT=""
DIRECTOR=""
RELEASE_DATE=""
RUNNING_TIME=""
LANGUAGE=""
BUDGET=""
BOX_OFFICE=""
COVER=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        -i|--input) INPUT="$2"; shift 2 ;;
        -o|--output) OUTPUT="$2"; shift 2 ;;
        --director) DIRECTOR="$2"; shift 2 ;;
        --release-date) RELEASE_DATE="$2"; shift 2 ;;
        --running-time) RUNNING_TIME="$2"; shift 2 ;;
        --language) LANGUAGE="$2"; shift 2 ;;
        --budget) BUDGET="$2"; shift 2 ;;
        --box-office) BOX_OFFICE="$2"; shift 2 ;;
        --cover) COVER="$2"; shift 2 ;;
        -h|--help) usage 0 ;;
        *)
            echo "Unknown option: $1" >&2
            usage 1
            ;;
    esac
done

if [[ -z "$INPUT" || ! -f "$INPUT" ]]; then
    echo "Error: valid --input MKV file is required." >&2
    exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1 || ! command -v ffprobe >/dev/null 2>&1; then
    echo "Error: ffmpeg and ffprobe must be installed and in PATH." >&2
    exit 1
fi

INPLACE=false
if [[ -z "$OUTPUT" || "$OUTPUT" == "$INPUT" ]]; then
    INPLACE=true
    TMP_DIR="$(dirname "$INPUT")"
    OUTPUT="$(mktemp "$TMP_DIR/.ds_tag_XXXXXX.mkv")"
    trap 'rm -f "$OUTPUT"' EXIT
fi

CMD=(ffmpeg -hide_banner -loglevel error -y -i "$INPUT" -map 0 -c copy)

[[ -n "$DIRECTOR" ]] && CMD+=(-metadata "DIRECTOR=$DIRECTOR")
[[ -n "$RELEASE_DATE" ]] && CMD+=(-metadata "RELEASE_DATE=$RELEASE_DATE")
[[ -n "$RUNNING_TIME" ]] && CMD+=(-metadata "RUNNING_TIME=$RUNNING_TIME")
[[ -n "$LANGUAGE" ]] && CMD+=(-metadata "LANGUAGE=$LANGUAGE")
[[ -n "$BUDGET" ]] && CMD+=(-metadata "BUDGET=$BUDGET")
[[ -n "$BOX_OFFICE" ]] && CMD+=(-metadata "BOX_OFFICE=$BOX_OFFICE")

if [[ -n "$COVER" ]]; then
    if [[ ! -f "$COVER" ]]; then
        echo "Error: cover file not found: '$COVER'" >&2
        exit 1
    fi
    EXISTING_ATTACHMENTS="$(ffprobe -v error -select_streams t -show_entries stream=index -of csv=p=0 "$INPUT" | wc -l | tr -d ' ')"
    LOWER_COVER="$(printf '%s' "$COVER" | tr '[:upper:]' '[:lower:]')"
    case "$LOWER_COVER" in
        *.png) MIME="image/png"; COVER_NAME="cover.png" ;;
        *.webp) MIME="image/webp"; COVER_NAME="cover.webp" ;;
        *) MIME="image/jpeg"; COVER_NAME="cover.jpg" ;;
    esac
    CMD+=(
        -attach "$COVER"
        "-metadata:s:t:$EXISTING_ATTACHMENTS" "mimetype=$MIME"
        "-metadata:s:t:$EXISTING_ATTACHMENTS" "filename=$COVER_NAME"
    )
fi

CMD+=("$OUTPUT")
"${CMD[@]}"

if [[ "$INPLACE" == true ]]; then
    mv -f "$OUTPUT" "$INPUT"
    trap - EXIT
    echo "Updated MKV metadata in-place: $INPUT"
else
    echo "Wrote tagged MKV: $OUTPUT"
fi
