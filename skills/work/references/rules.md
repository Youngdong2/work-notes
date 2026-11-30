# work/ folder rules

Full rules for the private work/ folder. The always-on subset is injected at session start by the plugin hook.
Numbers (14 days, 5 questions, 15 docs, 10 MB, 100 files, ~100 lines) are defaults chosen by the plugin author, not research results. Change them freely.

## Where things live

- Each repo gets `work/` at its root, excluded through the repo's `info/exclude` file, not the shared `.gitignore`: your private notes should not change a file your team shares.
- Work that has no repo (server setup, experiments) gets its own folder. That folder *is* the notes folder (same layout) and has an empty `.work-notes` marker so the session-start hook finds it.
- Raw data lives outside the repo: `$WORKNOTES_DATA_DIR/<repo>/<YYYY-MM-DD_topic>/` if that variable is set (or your global instructions name a folder), otherwise `../_data/<repo>/<YYYY-MM-DD_topic>/` next to the repo.
- `work/` has its own local git (`git init` inside it, no remote). It gives you undo for rewrites and a history instead of a diary. The notes stay on this machine; moving them to another computer means copying `work/` with its `.git`.

## README.md: the entry point

Sections, in this order:
1. Purpose (one or two lines)
2. Current state (one date, a few lines). Rewrite it; do not append dated entries. History is in work/'s git log.
3. Next steps
4. Open questions: only things the user (or another person) must answer. Aim for at most 5; when there are more, bring them up one at a time with a recommendation. Remove a question once answered; record the answer in decisions.md if it is a decision.
5. Documents: only what the current task needs or what is read often. At most 15 lines; point to a folder when there are more. In-progress plans get one line plus a link.
6. Pitfalls / do-nots
7. `Last tidy: YYYY-MM-DD`

Keep it around 100 lines. The hook injects at most 8,000 bytes (about 2,700 characters of Korean or Japanese).

## decisions.md

- Record a decision only if it is hard to reverse, changes direction, scope or constraints, or the user may later ask why. Implementation choices go in the plan's "Findings" or in commit messages.
- One line each: `YYYY-MM-DD-n` · decision (one or two sentences) · reason or source doc · who.
- "Who" is one of: `user`, `user (Claude proposed)`, `Claude (delegated)`, or another person's name.
  - Claude may decide easily reversible choices inside code and docs and mark them `Claude (delegated)`.
  - Anything visible outside the repo, cost, schedule or scope changes: do not decide; put it in README's open questions.
- Never edit an old line's content. To change it, add a new line and append `→ superseded by YYYY-MM-DD-n` or `→ confirmed YYYY-MM-DD` to the old one.
- A decision spanning repos is recorded in the repo where it was made; others link to it.

## Folders (create only what you need)

| Folder | Holds |
|---|---|
| `plans/` | Plans in progress. Sections: Goal / Progress (dated checkboxes) / Findings / Outcome |
| `design/` | Designs that are currently valid. Fixed names, edited in place; use `v2`, `v3` when you must keep an older version |
| `research/` | Research used only by this repo (shared research belongs in a workspace-level folder) |
| `reviews/YYYY-MM-DD_topic/` | Cross-model or peer reviews: brief, each reviewer's answer, decided |
| `share/` | Things sent to other people |
| `screens/YYYY-MM-DD_topic/` | Screenshots |
| `prototype/` | Mockups |
| `archive/` | Finished plans, superseded docs, old reviews and screenshots |

- Anything outside `archive/` is valid. No status line needed.
- When moving a doc to `archive/`, put `Done YYYY-MM-DD` or `Superseded → <new file name>` on its first line.
- Exclude `archive/` when searching for the current task; open it only for history.

## Names and links

- Date prefix `YYYY-MM-DD_topic` only for point-in-time docs (plans, reviews, research, screenshots). README, decisions and designs have no date.
- Versions are `v2`, `v3`, not `2`, `final`, `new`.
- Inside work/, use relative links and fix them when you move a file to `archive/`.

## When docs and code disagree

- A doc describing current behaviour that disagrees with the code: follow the code and report the difference.
- A plan or design that disagrees with the code: check whether it is not done yet or outdated. If implementing that design is today's task, the design is the target.

## Non-document material

- Recordings, raw eval output (traces, logs), large results and copies of other repos go to the data folder. Point scripts' output there before running them.
- work/ keeps conclusions (scores, summaries) and the paths needed to reproduce.
- A file over 10 MB or a folder over 100 files inside work/: move it to the data folder right away, then check that docs, scripts and datasets still open the new paths.
- Other repos: record URL and commit. If you really need files, copy them without `.git` into the data folder.
- Delete `.DS_Store` and `__pycache__`. Never store secrets.
- Datasets keep input and expected output in one JSONL file. Inputs that cannot live in JSONL (audio) are referenced by data-folder path.

## Tidying

- When a unit of work ends (PR merged, experiment done, demo given): archive finished plans and superseded docs, sync README's document list and questions with reality, commit.
- At session start, if `Last tidy` is older than 14 days, offer a tidy in one line. A tidy: compare README's list with the files, deal with plans untouched for a long time, look for large or raw files.
- A finished work folder is zipped into a workspace archive folder only after the user confirms, with its git history. Before zipping, fix any shared research notes that point into it.
