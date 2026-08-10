#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
. "$ROOT/scripts/config.sh"
DIST="$ROOT/dist"
ARCHIVE="$DIST/$PACKAGE.lha"

command -v lhasa >/dev/null 2>&1 || {
    echo "error: lhasa required" >&2; exit 1;
}

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM
(cd "$TMP" && lhasa x "$ARCHIVE" >/dev/null)

test -f "$TMP/$PACKAGE/$DOOR_FILE"
test -f "$TMP/$PACKAGE/README"
test -f "$TMP/$PACKAGE/LICENSE"
test -f "$TMP/$PACKAGE/Docs/INSTALL"
cmp "$ROOT/$DOOR_FILE" "$TMP/$PACKAGE/$DOOR_FILE"
(cd "$DIST" && sha256sum -c SHA256SUMS >/dev/null)

for file in "$DIST/$PACKAGE.readme" "$TMP/$PACKAGE/README" \
    "$TMP/$PACKAGE/LICENSE" "$TMP/$PACKAGE/Docs/INSTALL"; do
    if LC_ALL=C grep -q '[^ -~[:space:]]' "$file"; then
        echo "error: non-ASCII content in $file" >&2
        exit 1
    fi
    awk 'length > 78 { exit 1 }' "$file" || {
        echo "error: line over 78 chars in $file" >&2
        exit 1
    }
done

grep -q '^Short:' "$DIST/$PACKAGE.readme"
grep -q '^Uploader:' "$DIST/$PACKAGE.readme"
grep -q '^Author:' "$DIST/$PACKAGE.readme"
grep -q "^Type:         $AMINET_TYPE\$" "$DIST/$PACKAGE.readme"
grep -q "^Version:      $VERSION\$" "$DIST/$PACKAGE.readme"
grep -q '^Architecture: generic$' "$DIST/$PACKAGE.readme"

echo "Aminet package validation passed."
