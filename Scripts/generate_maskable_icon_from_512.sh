#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-assets/favicon/favicon-512x512.png}"
OUT="${2:-assets/favicon/favicon-maskable-512x512.png}"
BG="${3:-#1a1a1a}"
INNER_SIZE="${4:-384}" # ~75% of 512px to keep artwork inside the 80% safe zone

if [[ ! -f "$SRC" ]]; then
  echo "Error: Source image not found at '$SRC'" >&2
  exit 1
fi

CMD="$(command -v magick || command -v convert || true)"
if [[ -z "$CMD" ]]; then
  echo "Error: ImageMagick ('magick' or 'convert') is not installed." >&2
  echo "Install it on Debian with: sudo apt update && sudo apt install imagemagick" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT")"

"$CMD" "$SRC" \
  -resize "${INNER_SIZE}x${INNER_SIZE}" \
  -background "$BG" \
  -gravity center \
  -extent 512x512 \
  -strip \
  "$OUT"

echo "Generated maskable icon: $OUT (bg: $BG, inner: ${INNER_SIZE}x${INNER_SIZE})"
