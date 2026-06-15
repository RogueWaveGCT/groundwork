---
name: sandbox-setup
description: Create a standard sandbox folder structure in a directory the user names. Use when the user wants to set up a new workspace, scaffold project folders, or says "set up a sandbox", "create the folder structure", "make me a working folder", or "where should I put these files". Builds 01_inbox, 02_working, 03_outputs, 04_reference and _backups so inputs, work-in-progress, finished outputs and reference material each have a home.
---

# Sandbox setup

Creates a clean, predictable folder structure so files do not pile up loose in one
directory. Every file gets a home: raw inputs, work in progress, finished outputs,
reference material, and backups.

## The structure

```
<target>/
  01_inbox/      raw inputs dropped in for processing
  02_working/    work in progress, disposable intermediates
  03_outputs/    finished outputs ready to use or share
  04_reference/  reference material kept to hand
  _backups/      timestamped copies made before risky changes
```

## How to run it

1. Confirm the target directory with the user. Use an absolute path. Never assume
   the current directory.
2. Run the script:

   ```bash
   bash scripts/setup.sh "<absolute target path>"
   ```

3. Report back the folders that were created and the ones that already existed.

## Safety

The script is idempotent: it only creates folders, it never deletes or overwrites
anything, and it refuses to run at the filesystem root. If a folder already exists
it is left untouched. Run it as many times as you like.
