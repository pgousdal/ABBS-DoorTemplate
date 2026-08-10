#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
. "$ROOT/scripts/config.sh"
DOOR="$ROOT/$DOOR_FILE"

test -f "$DOOR" || { echo "error: missing $DOOR_FILE" >&2; exit 1; }
grep -q '^OPTIONS RESULTS' "$DOOR"
grep -q 'ADDRESS()' "$DOOR"
grep -q 'ABBS NODE #' "$DOOR"
grep -q 'WRITETEXT' "$DOOR"
grep -q 'OUTIMAGE' "$DOOR"
grep -q 'ELSE SAY' "$DOOR"

if grep -E '^[[:space:]]*ADDRESS[[:space:]]+.*ABBS' "$DOOR" >/dev/null; then
    echo "error: hard-coded ADDRESS statement found" >&2
    exit 1
fi

case "$PACKAGE" in *[!A-Za-z0-9_-]*|'') echo "error: unsafe PACKAGE" >&2; exit 1;; esac
case "$DOOR_FILE" in */*|'') echo "error: DOOR_FILE must be root filename" >&2; exit 1;; esac

echo "Source/template validation passed."
