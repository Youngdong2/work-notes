# Vault rules

This vault is my wiki for AI agents. It is opened on several devices, so this file and every note must make sense on any of them.

Purpose: whichever agent and device opens it, it can understand me right away and help manage work, money, career and health.
- Prefer an accurate current state over a lot of content (entry point: `Now.md`)
- Notes about the outside world are fine, but say why they are kept (how they connect to my interests, judgments or study)

## About me
<Name. Role and organisation. Interests. What I am doing now is in `Now.md`.>

## Layout
- `Now.md`: list of current-state pages. Questions about my work, people, decisions or progress start there. Page rules are in that file
- `Daily/`, `Weekly/`: daily and weekly notes · `0.Projects/`: things with both a deadline and a completion condition · `3.Archive/`: finished things
- `1.Areas/<Area>/`: ongoing areas. `<Area>.md` is the dashboard; area-specific rules are in that folder's `CLAUDE.md`, read before touching its notes
- `2.Resources/`: clippings and reading notes
- `Templates/`: templates · `Procedures.md`: note format and occasional procedures

## Must follow
- Ask before deleting or moving notes. Announce new notes in one line (what, where)
- No machine-local paths (`~/...`, `/Users/...`, `/home/...`). Name work folders only by name; link only to notes in the vault (`[[...]]`)
- Software designs and detailed decisions stay in the repo's work/ folder. The vault records what was done, results, and decisions that changed direction, with reasons
- Do not change the Daily template's section names or order. Reflections are my words verbatim, never invented
- No content without a source. Mark uncertain content "needs confirmation"
- Keep what I wrote apart from what AI organised. Notes say which with `by` (details: frontmatter in `Procedures.md`); everything under `2.Resources/` counts as AI-organised

## Writing to the vault
- Read "Writing notes" in `Procedures.md` before creating or editing notes
- Phrases: "note this / capture / memo" → today's Daily, memo section · "today's intention / tasks / reflection" → that section of today's Daily · other phrases → the matching procedure in `Procedures.md`

## This file
- Only rules needed every time. Note formats and procedures go in `Procedures.md`, area rules in each area's `CLAUDE.md`
- `AGENTS.md` only points here. Edit rules in this one place
