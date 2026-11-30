#!/usr/bin/env bash
# SessionStart hook: if the project has a work/ folder, put the always-on rules
# and work/README.md into the session context, plus a staleness warning.
# Prints plain text to stdout (SessionStart adds stdout to context). Never fails the session.

set -u
dir="${CLAUDE_PROJECT_DIR:-$PWD}"
work="$dir/work"
readme="$work/README.md"
stale_days="${WORKNOTES_STALE_DAYS:-14}"
max_chars="${WORKNOTES_MAX_CHARS:-8000}"

[ -f "$readme" ] || exit 0

now=$(date +%s)

mtime() { stat -f %m "$1" 2>/dev/null || stat -c %Y "$1" 2>/dev/null || echo "$now"; }
to_epoch() { date -j -f %Y-%m-%d "$1" +%s 2>/dev/null || date -d "$1" +%s 2>/dev/null || echo ""; }
days_since() { echo $(( (now - $1) / 86400 )); }

cat <<'EOF'
## work/ folder (work-notes)
This repo has a private, git-excluded work/ folder: design notes, decisions, plans, reviews. Rules that always apply:
- Start: read work/README.md (below), then open the plans/designs/decisions relevant to today's task. If its "current state" date is old or contradicts recent commits, say so before relying on it. When delegating to a subagent, pass the work/ file paths it needs.
- End of a session, a hand-off, or a finished unit of work: update README's current state / next steps / open questions, then commit inside work/ (work/ has its own local git; never push it).
- decisions.md: only decisions that are hard to reverse or change direction/scope. Questions only the user can answer go to README's open questions; remove them once answered.
- Raw data (recordings, eval traces, logs, cloned repos) goes to the data folder outside the repo, chosen before the run. work/ keeps conclusions and paths.
- Search may skip ignored folders. Never treat "not found by search" as "does not exist"; check work/ with ls or a grep that names the path.
- Creating, reorganising or tidying work/ docs: use the `work` skill (it has the full rules).
EOF

notes=""
age=$(days_since "$(mtime "$readme")")
if [ "$age" -gt "$stale_days" ]; then
  notes="$notes
- work/README.md was last modified $age days ago. Treat its current state as possibly stale."
fi
if [ -d "$dir/.git" ] && command -v git >/dev/null 2>&1; then
  last_commit=$(git -C "$dir" log -1 --format=%ct 2>/dev/null || echo "")
  if [ -n "$last_commit" ] && [ "$last_commit" -gt "$(mtime "$readme")" ]; then
    notes="$notes
- The repo has commits newer than work/README.md (latest: $(git -C "$dir" log -1 --format='%ad %s' --date=short 2>/dev/null)). Check what changed before trusting the README."
  fi
fi
tidy=$(grep -Eo '(Last tidy|Last tidied|마지막 정리)[^0-9]*[0-9]{4}-[0-9]{2}-[0-9]{2}' "$readme" 2>/dev/null | grep -Eo '[0-9]{4}-[0-9]{2}-[0-9]{2}' | tail -1)
if [ -n "$tidy" ]; then
  te=$(to_epoch "$tidy")
  if [ -n "$te" ] && [ "$(days_since "$te")" -gt "$stale_days" ]; then
    notes="$notes
- Last tidy was $tidy. Offer a work/ tidy in one line (do not start it unasked)."
  fi
fi
if [ -n "$notes" ]; then
  printf '\n### Staleness\n%s\n' "$notes"
fi

size=$(wc -c < "$readme" | tr -d ' ')
printf '\n### work/README.md\n'
if [ "$size" -gt "$max_chars" ]; then
  head -c "$max_chars" "$readme"
  printf '\n\n[Truncated at %s of %s bytes. Read work/README.md for the rest, and shorten it during the next tidy.]\n' "$max_chars" "$size"
else
  cat "$readme"
fi
exit 0
