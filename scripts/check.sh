#!/bin/sh
# Run before publishing: sh scripts/check.sh
cd "$(dirname "$0")/.." || exit 1
fail=0
bad() { echo "FAIL: $1"; fail=1; }

# the built files are up to date
tmp=$(mktemp -d)
cp Gruvbox.theme.css "$tmp"/
sh build.sh
for f in Gruvbox.theme.css; do cmp -s "$f" "$tmp/$f" || bad "$f is out of date, run build.sh"; done
rm -rf "$tmp"

# strip comments, then inspect the code
strip() { awk 'BEGIN{c=0} { s=$0; o=""; while (length(s)) { if (c) { i=index(s,"*/"); if (!i) { s=""; break } s=substr(s,i+2); c=0 } else { i=index(s,"/*"); if (!i) { o=o s; s=""; break } o=o substr(s,1,i-1); s=substr(s,i+2); c=1 } } print o }' "$1"; }

for f in Gruvbox.theme.css; do
    code=$(strip "$f")
    o=$(printf '%s' "$code" | tr -cd '{' | wc -c); c=$(printf '%s' "$code" | tr -cd '}' | wc -c)
    [ "$o" = "$c" ] || bad "$f: unbalanced braces ($o open, $c close)"
    o=$(printf '%s' "$code" | tr -cd '(' | wc -c); c=$(printf '%s' "$code" | tr -cd ')' | wc -c)
    [ "$o" = "$c" ] || bad "$f: unbalanced parentheses"
    printf '%s' "$code" | grep -q '@import'  && bad "$f: @import"
    printf '%s' "$code" | grep -q ':has('    && bad "$f: :has()"
    printf '%s' "$code" | grep -q 'backdrop-filter' && bad "$f: backdrop-filter"
    printf '%s' "$code" | grep -q 'will-change' && bad "$f: will-change"
    printf '%s' "$code" | grep -Eq 'url\((["'"'"']?)(https?:|//)' && bad "$f: external url"
done

# colours are only defined in the palette
for f in src/*.css; do
    case "$f" in src/10-palette.css|src/90-icon.css) continue;; esac
    strip "$f" | grep -Eq '#[0-9a-fA-F]{3,8}([^0-9a-zA-Z_-]|$)' && bad "$f: hard-coded colour outside the palette"
done

# every variable that is read is defined
for f in Gruvbox.theme.css; do
    for v in $(strip "$f" | grep -o 'var(--gb-[a-z0-9-]*)' | sort -u | sed 's/var(//;s/)//'); do
        strip "$f" | grep -q -- "$v:" || bad "$f: $v is used but never defined"
    done
done

# the theme header must be the first thing in the file
head -c 3 Gruvbox.theme.css | grep -q '/\*\*' || bad "header is not first"

[ "$fail" = 0 ] && echo "OK"
exit "$fail"
