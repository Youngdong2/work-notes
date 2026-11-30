---
name: setup-machine
description: Link the user's global Claude Code instructions (~/.claude/CLAUDE.md) to global/CLAUDE.md in a local clone of the work-notes repo, so every machine shares one file that updates with git pull, and check that the folders and vault it points to exist. Run manually when setting up another computer.
disable-model-invocation: true
---

# Set up a machine

`global/CLAUDE.md` in this repo is the author's own global instructions. Anyone else should treat it as an example: fork the repo and edit the file, or write their own. If the user is not using their own fork, show the file, explain each section, and offer to adapt it instead of linking it.

The installed plugin lives in a versioned cache, so do not link into it. Link into a normal clone the user edits and pulls.

## Procedure

1. Find or make the clone. Ask where it should live (the author keeps it in the workspace folder). If it is missing, `git clone` the user's repo there. If it exists, `git pull`.
2. Read `<clone>/global/CLAUDE.md` and the current `~/.claude/CLAUDE.md`.
   - Already a symlink to that file: report it and go to step 4.
   - A regular file that differs: show the difference section by section. Lines only in the local file may be newer edits or machine-specific. Ask whether to move them into the repo file (then commit them) or drop them.
3. After the user agrees, move the local file to `~/.claude/CLAUDE.md.bak-<YYYYMMDD-HHMMSS>` and create the link: `ln -s <clone>/global/CLAUDE.md ~/.claude/CLAUDE.md`.
4. Check what the file points to, one line each:
   - The vault path in its `@...` import exists (if not: sync may be unfinished or the path differs on this OS; ask, do not create it).
   - The workspace folder and its `_data`, `_research`, `_archive` subfolders exist. Create missing ones only after asking.
   - Tools it mentions (for example cross-review CLIs) are installed. Report missing ones; do not install them unasked.
5. Tell the user: edits to the global rules are now edits to `<clone>/global/CLAUDE.md`; commit and push them, and `git pull` on other machines. Changes apply from the next session.

Never put secrets, server addresses or machine-only facts in the global file. Those belong in this machine's Claude memory.
