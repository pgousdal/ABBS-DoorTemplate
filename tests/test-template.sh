#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
. "$ROOT/scripts/config.sh"

test -f "$ROOT/$DOOR_FILE"
grep -q 'ABBS:Doors/' "$ROOT/docs/INSTALL.md"
grep -q 'A-type' "$ROOT/docs/ABBS-DOOR-MODEL.md"
grep -q 'AmigaOS Shell' "$ROOT/docs/RELEASE-CHECKLIST.md"
grep -q 'local ABBS' "$ROOT/docs/RELEASE-CHECKLIST.md"
grep -q 'remote Telnet' "$ROOT/docs/RELEASE-CHECKLIST.md"

if command -v git >/dev/null 2>&1 && git -C "$ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    if git -C "$ROOT" ls-files | grep -E '(^|/)dist/|\.lha$' >/dev/null; then
        echo "error: generated artifact tracked" >&2
        exit 1
    fi
fi
echo "Template regression checks passed."
