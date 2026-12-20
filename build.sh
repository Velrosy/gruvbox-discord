#!/bin/sh
# Builds Gruvbox.theme.css from src/.
set -e
cd "$(dirname "$0")"

: > Gruvbox.theme.css
sep=
for f in src/*.css; do
    printf '%s' "$sep" >> Gruvbox.theme.css
    cat "$f" >> Gruvbox.theme.css
    sep='
'
done
