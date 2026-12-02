---
tags: [meta]
created: <YYYY-MM-DD>
---

# Procedures

Note format and occasional procedures. Read only when doing that task. Rules for every session are in `CLAUDE.md`.

## Writing notes

### Frontmatter
Every note opens and closes with `---`. Use only these keys; do not invent new ones.

| Note | Keys |
|---|---|
| Daily | `created` · `week: "[[YYYY-Www]]"` · `tags: [daily]` |
| Weekly | `created` · `week: YYYY-Www` · `tags: [weekly]` |
| Current-state page | `tags` (includes `state`) · `status` (active/paused/done) · `created` · `updated` |
| Area note | `tags` · `created` · `updated` (when edited) · `source` (if any) |
| Project | `tags: [project]` · `created` · `deadline` · `completion` · `status` |

- Dates are `YYYY-MM-DD`. `created` for the day made, `updated` for the day edited. Source goes in `source`
- Lists are `[a, b]`. Quote values containing `[[links]]`, colons or `#`
- When editing an existing note, keep its existing keys
- Every note except Daily, Weekly and `2.Resources/` also gets two keys:
  - `description`: one line on what the note is, so an agent can pick notes without opening them
  - `by`: whose knowledge it is. `me` (I wrote or said it) · `ai` (AI read sources and organised them) · `together` (AI organised it while talking with me)
  - Add them to new notes from the start. Add them to existing notes only when editing them; never back-fill in bulk (that would be guessing)
  - In `by: me` notes, add only my words verbatim. AI-organised content goes in an `ai` or `together` note that links to it

### How to write
- Internal links `[[Note name]]`, tasks `- [ ]`
- "note this / capture / memo: X" → bullet in today's Daily memo section
- "today's intention: X" → intention section · "today's tasks: A, B, C" → task section as checkboxes
- "today's reflection: X" → reflection section, verbatim
- If today's Daily does not exist, create it from `Templates/Daily.md`
- If the intended action is ambiguous, say how you understood it and proceed

## Wrapping up
- "Wrap up the day": read today's Daily, move unfinished tasks to "carry over", ask me for the reflection sentence
- Other endings ("let's stop here"): end of session. Draft what was done in this session as a memo bullet, write it after I confirm

## Weekly review
Only when I ask. Read the week's Daily notes and current-state pages, fill `Weekly/<week>.md`: three achievements (with results), blockers, three intentions for next week, changes per page. Do not invent goals I did not set. The one-line retrospective comes from me.

## Projects
- "Add project: <name>, deadline <date>, done when <...>": create `0.Projects/<name>.md` only if both a deadline and a completion condition are given
- "<project> done": check the completion list, then ask whether to move it to `3.Archive/`
