---
name: work
description: Private git-excluded work/ notes for a repo (README entry point, decisions.md, plans, designs, reviews, archive). Use when asked to set up work notes, record a decision in work/, update work/ at the end of a session or before a hand-off, or tidy work/. Only for projects that already have work notes, unless the user asks to set them up.
---

# work/ notes

Full rules: [references/rules.md](references/rules.md). Read them before writing or moving notes.

If the project has no work notes (no `work/.git` in the repo, no `.work-notes` marker in a repo-less folder) and the user did not ask to set them up, do nothing and do not create them.

## Set up

In a git repo:
1. Find the checkout root: `git rev-parse --show-toplevel`.
2. If the outer repo tracks anything under `work/` (`git ls-files work`), stop and tell the user. Excluding does not untrack files.
3. Find the exclude file with `git rev-parse --path-format=absolute --git-path info/exclude` (works in worktrees) and add `/work/` if missing. Do not edit the shared `.gitignore`. If it already ignores `work/`, leave it.
4. If `work/` already exists, keep every file and any existing `work/.git`; only add what is missing.
5. Create `work/README.md` with the sections from the rules (purpose in the user's words; other sections may be empty) and `work/decisions.md` with a one-line header.
6. Inside `work/`: `git init` if needed, `.gitignore` with `.DS_Store` and `__pycache__/`, first commit. Never add a remote. If the commit fails because git has no user name or email, say so: the files exist but are not committed.
7. Verify with `git check-ignore -q work/README.md` from the root, and report in one line.

In a folder without a repo: the folder itself holds the notes. Create `README.md`, `decisions.md`, an empty `.work-notes` marker, `git init`, first commit.

## Restore on another computer

Notes are not in the outer repo, so a fresh clone has none. Copy the old machine's `work/` *including* `work/.git` into the clone (any private channel), then do steps 2, 3 and 7 above. Never initialise over restored notes.

## Record a decision

Apply the decisions.md rules. If only the user can decide, add an open question to the README instead.

## End of session or hand-off

When the user ends the session, hands the work to someone else, or a unit of work finishes:
1. Rewrite the README's current state (today's date), next steps and open questions from this session. No dated log.
2. If a plan advanced, tick its progress and add findings.
3. Move finished or superseded docs to `archive/` with the first-line marker, and fix links to them.
4. Commit inside the notes' git with a short message.
5. Report in one or two lines.

## Tidy

When the user asks, or accepts the one-line offer at session start. Commit the notes first so the tidy can be undone.
1. Inventory: size and file count, files over 10 MB, folders over 100 files, files the README does not mention, plans untouched for weeks.
2. Move raw material to the data folder and fix every path pointing to it (scripts, datasets, docs). Search by explicit path (`grep -rn PATTERN work/`).
3. Archive finished or superseded docs with first-line markers and fix links. If unsure, leave it and list it.
4. Rewrite the README to the rule format; set `Last tidy`.
5. Never rewrite old decisions.md lines. Pending confirmations go to the README's open questions (at most 5); list the rest in the report with a recommendation each.
6. Check that the outer repo's `git status` is unchanged, then commit inside the notes.
7. Report what moved where, what was archived and why, what was left, and the before/after size.

Only `.DS_Store` and `__pycache__` may be deleted. Everything else is moved.
