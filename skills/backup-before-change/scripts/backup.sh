#!/usr/bin/env bash
# backup.sh: copy a named file or folder into a sibling _backups/<timestamp>/ before
# it is changed. Copy only. Never moves. Never deletes.
#
# Usage: bash backup.sh "<absolute path to file or folder>"

set -euo pipefail

SRC="${1:-}"

if [ -z "$SRC" ]; then
  echo "Error: no path given." >&2
  echo "Usage: bash backup.sh \"<absolute path to file or folder>\"" >&2
  exit 1
fi

if [ ! -e "$SRC" ]; then
  echo "Error: path does not exist: $SRC" >&2
  exit 1
fi

# Strip any trailing slash, then split into parent dir and base name.
SRC="${SRC%/}"
PARENT="$(dirname "$SRC")"
BASE="$(basename "$SRC")"

STAMP="$(date +%Y-%m-%d_%H%M%S)"
DEST="$PARENT/_backups/$STAMP"

mkdir -p "$DEST"

# -R copies recursively for folders and works for single files too.
cp -R "$SRC" "$DEST/"

echo "Backed up:"
echo "  from: $SRC"
echo "  to:   $DEST/$BASE"
