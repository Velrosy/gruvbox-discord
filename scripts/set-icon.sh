#!/bin/sh
# Replaces the home button icon. Usage: sh scripts/set-icon.sh icon.png
# Use a small PNG (128x128 is plenty) with a transparent background. Only its shape is used,
# it is drawn in the current text colour.
set -e
cd "$(dirname "$0")/.."

[ -f "$1" ] || { echo "usage: sh scripts/set-icon.sh icon.png"; exit 1; }
[ "$(head -c 8 "$1" | od -An -tx1 | tr -d ' \n')" = "89504e470d0a1a0a" ] || { echo "not a PNG file"; exit 1; }
[ "$(wc -c < "$1")" -le 40960 ] || { echo "file is larger than 40 KB"; exit 1; }

{
    printf '/* Home icon */\n'
    printf ':root { --gb-icon: url("data:image/png;base64,%s"); }\n' "$(base64 < "$1" | tr -d '\n')"
} > src/90-icon.css

sh build.sh
