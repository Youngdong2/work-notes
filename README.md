# work-notes

A Claude Code plugin for keeping private working notes next to your code: one git-excluded `work/` folder per repo that Claude actually reads, keeps current, and keeps small.

## The problem

If you work with Claude Code across many sessions, you end up writing design notes, decisions, plans and reviews somewhere. Keeping them in a git-ignored `work/` folder works at first, then:

- **Claude does not read them.** Nothing loads them at session start, and some search paths skip ignored folders, so "I searched and found nothing" happens even though the doc is right there.
- **The README becomes a diary.** A dated log keeps growing, the "current state" stops being updated, and the state ends up split across three files.
- **Stale docs mislead.** Old plans sit next to current ones and get followed.
- **Raw data piles up.** Recordings, eval traces and cloned repos mixed in with documents (in one real case: 5,700 files, 1.2 GB, mostly not documents).

## What it does

| Part | What it does |
|---|---|
| `SessionStart` hook | If the project has `work/README.md`, adds a short set of always-on rules plus the README to the session context, and warns when the README is older than 14 days or older than the latest commit. Silent in repos without `work/`. |
| `work` skill | Set up `work/` in a repo, record decisions, update state at the end of a session, tidy the folder. Full rules in [`skills/work/references/rules.md`](skills/work/references/rules.md). |
| `vault-setup` skill | Optional. Scaffold an Obsidian vault as a cross-device "about me and my current state" layer and connect it from `~/.claude/CLAUDE.md`. |
| `setup-machine` skill | Install or update your global `~/.claude/CLAUDE.md` from `global/CLAUDE.md` on another machine. |

### The conventions in one screen

- `work/` is excluded through `.git/info/exclude`, not the team's `.gitignore`.
- `work/` has its own local git with no remote: rewrites are undoable, and history replaces the diary.
- `work/README.md` is the entry point: purpose, current state (one date), next steps, up to 5 open questions, up to 15 doc links, pitfalls, last tidy date. About 100 lines.
- `decisions.md` keeps only decisions that are hard to reverse or change direction. Old lines are never edited, only marked superseded or confirmed. Claude may decide easily reversible things itself and says so.
- Finished or superseded docs go to `work/archive/` right away. Anything outside `archive/` is valid.
- Raw data lives in a data folder outside the repo; `work/` keeps conclusions and paths.

## Install

```
/plugin marketplace add youngdongkim2/work-notes
/plugin install work-notes@work-notes
```

Then, in a repo: "set up a work folder here". From then on every session in that repo starts with the README in context.

Settings (environment variables, optional): `WORKNOTES_STALE_DAYS` (default 14), `WORKNOTES_MAX_CHARS` (README characters injected, default 8000; Claude Code caps hook output at 10,000).

## About `global/CLAUDE.md`

This is the author's own global instructions file, in Korean, kept here so the author's other machines can install it with the `setup-machine` skill. It shows one way to wire things together (reply style, the vault import, the workspace and data folders). Read it as an example and write your own; the plugin works without it.

## Notes and limits

- Plugins cannot ship always-on instructions like `CLAUDE.md`; the hook's stdout is the supported way to add context at session start.
- The hook reads `work/` under the folder where the session started (`CLAUDE_PROJECT_DIR`). Start the session in the repo, not in a parent folder.
- Git worktrees do not contain your `work/` folder, since it is untracked.
- Whether a given search tool skips ignored folders depends on the tool, OS and version. The rules simply say: open `work/` by path and never treat "not found" as "does not exist".

## Background

The conventions came from cleaning up real `work/` folders and from public material on agent-facing docs, including Claude Code's memory and hooks documentation, OpenAI's ExecPlans and harness-engineering posts, GitHub Spec Kit, architecture decision records, and a 2026 study ([arXiv:2610.30571](https://arxiv.org/abs/2610.30571)) showing agents follow stale instruction files unless told to prefer the code and report the mismatch. The draft rules were cross-reviewed by two other models before use. The numbers are the author's defaults, not research results.

## License

MIT
