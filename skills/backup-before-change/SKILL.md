---
name: backup-before-change
description: Copy a named file or folder into a sibling _backups/<timestamp>/ before it is edited, so the original can always be recovered. Use whenever you are about to overwrite, edit or risk an existing file or folder, or when the user says "back this up first", "make a copy before you change it", "snapshot this", or "keep the original". It only ever copies; the original is left untouched.
---

# Back up before change

Takes a timestamped copy of a file or folder before any risky edit, so the original
is always recoverable. The copy lands in a `_backups/` folder sitting beside the item.

## When to use it

Run this before you overwrite or substantially edit any existing file the user
cares about. It is cheap insurance. If the change goes wrong, the original is one
folder away.

## How to run it

```bash
bash scripts/backup.sh "<absolute path to file or folder>"
```

The script:

- creates `_backups/<YYYY-MM-DD_HHMMSS>/` as a sibling of the item,
- copies the file or folder into it (recursively for folders),
- leaves the original exactly where it was.

Report the backup path back to the user so they know where the copy lives.

## Safety

Copy only. The script never moves and never deletes anything. The original is
untouched. If the path does not exist, the script stops and tells you, rather than
creating an empty backup.
