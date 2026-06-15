#!/usr/bin/env bash
# setup.sh: create the standard sandbox folder structure in a target directory.
# Idempotent. Creates folders only. Never deletes or overwrites. Refuses to run at
# the filesystem root.
#
# Usage: bash setup.sh "<absolute target path>"

set -euo pipefail

TARGET="${1:-}"

if [ -z "$TARGET" ]; then
  echo "Error: no target directory given." >&2
  echo "Usage: bash setup.sh \"<absolute target path>\"" >&2
  exit 1
fi

# Resolve to an absolute path without requiring the dir to exist yet.
case "$TARGET" in
  /*) ABS="$TARGET" ;;
  *)  ABS="$(pwd)/$TARGET" ;;
esac

# Refuse the filesystem root.
if [ "$ABS" = "/" ]; then
  echo "Error: refusing to run at the filesystem root (/)." >&2
  exit 1
fi

FOLDERS="01_inbox 02_working 03_outputs 04_reference _backups"

echo "Setting up sandbox in: $ABS"
mkdir -p "$ABS"

for f in $FOLDERS; do
  DIR="$ABS/$f"
  if [ -d "$DIR" ]; then
    echo "  exists:  $f"
  else
    mkdir -p "$DIR"
    echo "  created: $f"
  fi
done

echo "Done."
