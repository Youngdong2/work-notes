---
name: vault-setup
description: Scaffold an Obsidian vault that Claude Code uses as the user's personal wiki across machines (Now.md entry page, vault CLAUDE.md rules, Procedures.md, Daily template), and connect it from the user's global CLAUDE.md. Use when the user asks to set up a vault or second brain for Claude, or to connect an existing Obsidian vault to Claude Code.
disable-model-invocation: true
---

# Vault for Claude

The idea: a synced Obsidian vault is the cross-device layer. Facts about the user, current state of their work and life, and how notes are written live in the vault. Every machine reaches it through one line in the global `~/.claude/CLAUDE.md`. Machine-only things (local tools, servers) stay in that machine's Claude memory.

Templates are in [references/](references/) as `*.template.md` (renamed so they are never loaded as live instructions). They are starting points; adapt section names to the user's language.

## Procedure

1. Ask for the vault path. Defaults by sync method:
   - iCloud on macOS: `~/Library/Mobile Documents/iCloud~md~obsidian/Documents`
   - Otherwise: wherever the user's vault folder is
2. Look at what is already there. Never overwrite an existing file; if `CLAUDE.md`, `Now.md` or `Procedures.md` exist, show the difference and ask.
3. Create from the templates:
   - `CLAUDE.md`: vault rules, read every session (who the user is, folder map, must-follow rules). Fill "About me" only with what the user tells you.
   - `AGENTS.md`: one line pointing to `CLAUDE.md`, for other agents.
   - `Now.md`: the list of current-state pages. Questions about the user's work, people, decisions or progress start here.
   - `Procedures.md`: note format and occasional procedures, read only when doing them.
   - `Templates/Daily.md`: daily note template.
   - Folders: `Daily/`, `Weekly/`, `0.Projects/`, `1.Areas/`, `2.Resources/`, `3.Archive/`, `Templates/`.
4. Connect it: add to `~/.claude/CLAUDE.md` (create it if missing, after showing the user the lines):
   ```
   ## Vault
   - Location: `<vault path>`
   - For questions or tasks about my work, people, decisions or progress, read the matching page from the vault's `Now.md` first, wherever the session started.
   - Vault rules: @<vault path>/CLAUDE.md
   ```
   Escape spaces in the `@` path with `\ ` (for example `Mobile\ Documents`).
5. Report in one line what was created where.

## Rules worth keeping when you adapt the templates

- Store current state accurately rather than storing a lot. `Now.md` is the entry point.
- Never write facts without a source; mark uncertain ones "needs confirmation".
- Reflections and retrospectives are written in the user's own words, never invented.
- Keep the user's own knowledge apart from AI-organised knowledge (`by: me | ai | together`), and give every note a one-line `description`. The idea follows a 2026-10 interview with an Obsidian user of 10,000+ notes (Josh's newsletter): delegate to AI only what you can review, and know which notes are yours.
- Ask before deleting or moving notes. Announce new notes in one line.
- No machine-local paths in notes, so notes read the same on every device.
- Designs and detailed decisions of software work stay in that repo's work/ folder; the vault keeps what was done, results, and direction-changing decisions.
