# work-notes

English · [한국어](README.ko.md)

A Claude Code plugin for keeping private working notes next to your code: one git-excluded `work/` folder per repo that Claude actually reads, keeps current, and keeps small. It also helps you understand what the agent built (explanation docs), and can connect an Obsidian vault as the "about me" layer shared by all your machines.

## Why this exists

The author hands almost all implementation to Claude Code, and learned that working with an agent for long needs three kinds of memory.

**1. What happened in this repo — `work/`**
The agent forgets when a session ends, so yesterday's decisions get explained again today. Each repo gets private notes that the agent reads first in every session. Keeping notes turned out to be the easy part: the README became a diary, stale plans misled the agent, and raw data grew past a gigabyte. So the rule became "a short, accurate current state" rather than "write everything down".

**2. Who I am and where things stand — the Obsidian vault**
Much of what matters belongs to no repo: career, health, money, people, what is in progress. That lives in a vault synced across devices, so any agent on any machine can understand the author right away. The vault also keeps the current state accurate rather than large (entry point: `Now.md`); AI organises, but decisions and reflections stay in the author's own words.

**3. Did I understand and decide — the evidence box and explanation docs**
Once memory worked, another problem showed: the agent wrote the code and the reasons, the author received short conclusions, and a few weeks later could not explain their own decisions. Hence one principle: **hands to the AI; judgment, and the material for judgment, stay with you.** Receive reasons, not just results (evidence box, explanation docs); leave traces of your own thinking (who decided, in `decisions.md`; `by: me` in the vault); keep refilling the knowledge judgment needs (explanation docs, a known-concepts list).

All three live in one repo so that **every machine works the same way**: rules, global instructions and the vault connection come with one install and a `git pull`.

## The problem

What goes wrong with a plain git-ignored `work/` folder:

- **Claude does not read it.** Nothing loads it at session start, and some searches skip ignored folders.
- **The README becomes a diary.** The log grows; the current state stops being updated.
- **Stale docs mislead.** Old plans sit next to current ones and get followed.
- **Raw data piles up.** In one real case: 5,700 files, 1.2 GB, mostly not documents.
- **You stop understanding your own work.** You get conclusions, not reasons.

## How it fits together

```
~/.claude/CLAUDE.md ──@import──▶ Obsidian vault        (optional, vault-setup)
                                 Now.md · areas · daily

your-repo/
├── src/ ...              shared with the team
└── work/                 git-excluded, its own local git (no remote)
    ├── README.md         ◀── added to every session by the SessionStart hook
    ├── decisions.md
    ├── plans/  design/  reviews/
    ├── explain/          ◀── explanation docs (explain-doc)
    └── archive/

../_data/<repo>/          raw data: recordings, traces, logs
```

## What it does

| Part | What it does |
|---|---|
| `SessionStart` hook | In projects set up by the `work` skill, adds a short set of always-on rules plus the notes README to the session context, and warns when the README looks stale (old, older than your recent commits, or overdue for a tidy). Silent everywhere else. |
| `work` skill | Set up `work/` in a repo, record decisions, update state at the end of a session, tidy the folder. Full rules in [`skills/work/references/rules.md`](skills/work/references/rules.md). |
| `vault-setup` skill | Optional. Scaffold an Obsidian vault as a cross-device "about me and my current state" layer and connect it from `~/.claude/CLAUDE.md`. Notes carry a one-line `description` and a `by` key (`me` / `ai` / `together`) so your own knowledge stays apart from what AI organised. |
| `explain-doc` skill | On request, turn a change, module or concept into a one-page HTML explanation: one line, one diagram, one example traced end to end, reasons (why / rejected alternative / when it breaks), collapsed background, code and an optional quiz. Saved to `work/explain/`. |
| `setup-machine` skill | Link `~/.claude/CLAUDE.md` to `global/CLAUDE.md` in a clone of your fork, so all your machines share one global file. |

### The conventions in one screen

- `work/` is excluded through `.git/info/exclude`, not the team's `.gitignore`.
- `work/` has its own local git with no remote: rewrites are undoable, and history replaces the diary.
- `work/README.md` is the entry point: purpose, current state (one date), next steps, up to 5 open questions, up to 15 doc links, pitfalls, last tidy date. About 100 lines.
- `decisions.md` keeps only decisions that are hard to reverse or change direction. Old lines are never edited, only marked superseded or confirmed. Claude may decide easily reversible things itself and says so.
- Finished or superseded docs go to `work/archive/` right away. Anything outside `archive/` is valid.
- Raw data lives in a data folder outside the repo; `work/` keeps conclusions and paths.

## Install

```
/plugin marketplace add Youngdong2/work-notes
/plugin install work-notes@work-notes
```

Then, in a repo: `/work-notes:work set up work notes here` (or just ask). From then on, every session started in that repo gets the README in context.

Updates: third-party marketplaces do not auto-update by default. Run `claude plugin update work-notes@work-notes`, or turn on auto-update for the marketplace in `/plugin`.

Optional environment variables: `WORKNOTES_STALE_DAYS` (default 14), `WORKNOTES_MAX_BYTES` (README bytes injected, default and maximum 8000), `WORKNOTES_DATA_DIR` (where raw data goes).

### Skills

| Skill | Invoked by |
|---|---|
| `/work-notes:work` | You or Claude, in projects that already have work notes (or when you ask to set them up) |
| `/work-notes:vault-setup` | You only |
| `/work-notes:setup-machine` | You only |
| `/work-notes:explain-doc` | You or Claude, when you ask for an explanation doc |

### Privacy

Your notes never leave your machine through this plugin: `work/` is git-excluded and its own git has no remote. But the README *is* added to every Claude Code session in that repo, so it is sent to the model like anything else in your context. Do not keep secrets in it.

## Understanding what the agent did

Working fast with an agent can leave you with results you could not explain yourself. Two small pieces help, without quizzes in the middle of work:

- **Evidence box** (instructions, not part of the plugin): when the agent made a non-obvious choice, it adds three lines under its short answer: why, the rejected alternative, and when it breaks. Plugins cannot ship always-on instructions, so copy the rule into your own `~/.claude/CLAUDE.md`. The author's version is the "근거 상자" section of [`global/CLAUDE.md`](global/CLAUDE.md). In short: add it only when the agent picked a method you did not specify and can name the alternative it weighed, when it changed an external contract, stored data, permissions or failure behaviour, or when it relied on an unverified assumption; one box per answer; drop lines it cannot fill.
- **Explanation doc** (`explain-doc` skill): ask for one when you want to really understand something. The structure borrows from Geoffrey Litt's explain-diff skill, Anthropic's Explanatory and Learning output styles, and the community skills into, antivibe and humanlayer's visual-pr.

## Moving to another computer

1. Install the plugin (above).
2. Global instructions, if you keep them in your fork's `global/CLAUDE.md`: clone your fork, then run `/work-notes:setup-machine`. It links `~/.claude/CLAUDE.md` to the clone, so later changes arrive with `git pull`.
3. Existing work notes: they are not in the project repo. Copy each `work/` folder *with its `.git`* from the old machine into the new clone, then ask Claude to "restore work notes" (it re-adds the local git exclude and checks nothing is tracked).

## About `global/CLAUDE.md`

The author's own global instructions, in Korean: reply style, the evidence box, the vault import, the workspace and data folders, and working habits. It is here so the author's machines share one file. Read it as an example and write your own; the plugin works without it.

## Notes and limits

- Plugins cannot ship always-on instructions like `CLAUDE.md`; the hook's stdout is the supported way to add context at session start.
- The hook reads `work/` under the folder where the session started (`CLAUDE_PROJECT_DIR`). Start the session in the repo, not in a parent folder.
- Git worktrees do not contain your `work/` folder, since it is untracked. In a worktree the hook falls back to the main checkout's `work/` and gives its absolute path.
- Tested on macOS (bash 3.2). The hook also handles GNU `stat`/`date`, but Linux is untested.
- Whether a given search tool skips ignored folders depends on the tool, OS and version. The rules simply say: open `work/` by path and never treat "not found" as "does not exist".

## Background

The conventions came from cleaning up real work folders and from public material on agent-facing docs (Claude Code's memory and hooks docs, OpenAI's ExecPlans, decision records, GitHub Spec Kit). One finding shaped the rules most: in a 2026 study of 40 Python projects ([arXiv:2610.30571](https://arxiv.org/abs/2610.30571)), agents followed instruction files that contradicted the existing code about 90% of the time, often while noticing the conflict, until one sentence in the user's instructions gave the code precedence. The numbers in the rules are the author's defaults, not research results.

## License

MIT
