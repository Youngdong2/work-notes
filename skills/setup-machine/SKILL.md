---
name: setup-machine
description: Install or update the user's global Claude Code instructions (~/.claude/CLAUDE.md) from this plugin's global/CLAUDE.md on a new or existing machine, and check that the workspace folders and vault it points to exist. Use when the user sets up Claude Code on another computer, or asks to sync or update their global instructions from work-notes.
disable-model-invocation: true
---

# Set up a machine

The plugin ships the author's global instructions at `${CLAUDE_PLUGIN_ROOT}/global/CLAUDE.md`. Anyone else should treat it as an example and write their own; if the user is not the author, show it, explain each section, and offer to adapt it instead of copying it.

## Procedure

1. Read `${CLAUDE_PLUGIN_ROOT}/global/CLAUDE.md` and the current `~/.claude/CLAUDE.md` (it may not exist).
2. If both exist and differ, show the difference section by section. Lines that exist only in the local file may be machine-specific or newer edits: ask whether to keep them, and if they belong on every machine, suggest adding them to the plugin repo too.
3. After the user agrees, back up the local file to `~/.claude/CLAUDE.md.bak-YYYY-MM-DD` and write the new one.
4. Check what the file points to, and report each in one line:
   - The vault path in the `@...CLAUDE.md` import exists (if not: sync may not have finished, or the path differs on this OS; ask, do not create it).
   - The workspace folder exists. Create it and its `_data`, `_research`, `_archive` subfolders only after asking.
   - Tools it mentions (for example cross-review CLIs) are installed. Report missing ones; do not install them unasked.
5. Remind the user that the new instructions apply from the next session.

Never put secrets, server addresses or machine-only facts in the global file. Those belong in this machine's Claude memory.
