#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
. "$ROOT/scripts/config.sh"
DIST="$ROOT/dist"
STAGE="$DIST/stage"
ARCHIVE="$DIST/$PACKAGE.lha"
README="$DIST/$PACKAGE.readme"
EPOCH=${SOURCE_DATE_EPOCH:-$DEFAULT_SOURCE_DATE_EPOCH}

command -v jlha >/dev/null 2>&1 || {
    echo "error: jlha required (package: jlha-utils)" >&2; exit 1;
}

rm -rf "$STAGE"
mkdir -p "$STAGE/$PACKAGE/Docs"
cp "$ROOT/$DOOR_FILE" "$STAGE/$PACKAGE/$DOOR_FILE"
cp "$ROOT/packaging/aminet/README" "$STAGE/$PACKAGE/README"
cp "$ROOT/LICENSE" "$STAGE/$PACKAGE/LICENSE"
cp "$ROOT/packaging/aminet/INSTALL" "$STAGE/$PACKAGE/Docs/INSTALL"

sed -e "s/@PACKAGE@/$PACKAGE/g" \
    -e "s/@DOOR_FILE@/$DOOR_FILE/g" \
    -e "s/@VERSION@/$VERSION/g" \
    -e "s#@AMINET_TYPE@#$AMINET_TYPE#g" \
    "$ROOT/packaging/aminet/PACKAGE.readme.in" > "$README"

chmod 755 "$STAGE/$PACKAGE/$DOOR_FILE"
chmod 644 "$STAGE/$PACKAGE/README" "$STAGE/$PACKAGE/LICENSE" \
    "$STAGE/$PACKAGE/Docs/INSTALL" "$README"
find "$STAGE" -exec touch -d "@$EPOCH" {} +
touch -d "@$EPOCH" "$README"

rm -f "$ARCHIVE" "$DIST/SHA256SUMS"
(cd "$STAGE" && TZ=UTC jlha co5 "$ARCHIVE" "$PACKAGE")
(cd "$DIST" && sha256sum "$PACKAGE.lha" "$PACKAGE.readme" > SHA256SUMS)
rm -rf "$STAGE"
printf 'Built %s\n' "$ARCHIVE"
