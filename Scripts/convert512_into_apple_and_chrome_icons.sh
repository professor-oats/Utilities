#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-assets/favicon/favicon-512x512.png}"
OUT="${2:-assets/favicon}"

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

mkdir -p "$OUT"

"$CMD" "$SRC" -resize 180x180 -strip "$OUT/apple-touch-icon.png"
"$CMD" "$SRC" -resize 192x192 -strip "$OUT/favicon-192x192.png"

echo "Generated:"
echo "  - $OUT/apple-touch-icon.png (180x180)"
echo "  - $OUT/favicon-192x192.png (192x192)"
