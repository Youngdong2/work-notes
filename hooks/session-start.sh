#!/usr/bin/env bash
# SessionStart hook for work-notes.
# Active only where the `work` skill set things up:
#   - a repo with work/.git (the private notes repo), or
#   - a repo-less work folder with a .work-notes marker file at its root.
# Prints plain text (added to the session context). Never blocks the session.

set -u
export LC_ALL=C

start="${CLAUDE_PROJECT_DIR:-$PWD}"
root=$(git -C "$start" rev-parse --show-toplevel 2>/dev/null) || root="$start"

# Sets notes_dir/label/rel/kind if $1 holds notes; returns 1 otherwise.
find_notes() {
  if [ -d "$1/work/.git" ] && [ -f "$1/work/README.md" ] && [ ! -L "$1/work" ]; then
    notes_dir="$1/work"; label="work/"; rel="work/README.md"; kind=repo
  elif [ -f "$1/.work-notes" ] && [ -f "$1/README.md" ]; then
    notes_dir="$1"; label="this folder"; rel="README.md"; kind=folder
  else
    return 1
  fi
}

# Main checkout of a linked git worktree (parent of the common .git dir), or empty.
main_checkout() {
  local common
  common=$(git -C "$1" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || common=""
  case "$common" in
    /*) ;;
    *) common=$(git -C "$1" rev-parse --git-common-dir 2>/dev/null) || return 1
       [ -n "$common" ] || return 1
       common=$(cd "$1" 2>/dev/null && cd "$common" 2>/dev/null && pwd -P) || return 1 ;;
  esac
  [ "$(basename "$common")" = ".git" ] || return 1
  dirname "$common"
}

worktree_of=""
git_dir="$root"
if ! find_notes "$root"; then
  main=$(main_checkout "$root") || exit 0
  [ -n "$main" ] || exit 0
  here=$(cd "$root" 2>/dev/null && pwd -P) || here="$root"
  [ "$main" != "$here" ] || exit 0
  find_notes "$main" || exit 0
  worktree_of="$main"; git_dir="$main"
  label="$notes_dir/"; rel="$notes_dir/README.md"
fi
readme="$notes_dir/README.md"

num() { case "$1" in ''|*[!0-9]*) echo "$2" ;; *) echo "$1" ;; esac; }
stale_days=$(num "${WORKNOTES_STALE_DAYS:-}" 14)
max_bytes=$(num "${WORKNOTES_MAX_BYTES:-}" 8000)
[ "$max_bytes" -gt 8000 ] && max_bytes=8000

now=$(date +%s)
mtime() {
  local v
  v=$(stat -c %Y "$1" 2>/dev/null) || v=$(stat -f %m "$1" 2>/dev/null) || return 1
  case "$v" in ''|*[!0-9]*) return 1 ;; esac
  echo "$v"
}
to_epoch() { date -j -f %Y-%m-%d "$1" +%s 2>/dev/null || date -d "$1" +%s 2>/dev/null; }

# Read the README first, cut on a line boundary so multibyte text is never split.
size=$(wc -c < "$readme" 2>/dev/null | tr -d ' ') || exit 0
if [ "${size:-0}" -gt "$max_bytes" ]; then
  body=$(head -c "$max_bytes" "$readme" | sed '$d')
  body="$body

[Cut at $max_bytes of $size bytes. Read $rel for the rest, and shorten it at the next tidy.]"
else
  body=$(cat "$readme") || exit 0
fi

cat <<EOF
## Private work notes (work-notes plugin)
EOF
[ -n "$worktree_of" ] && printf 'This session is a git worktree of %s; notes live there. Open and edit them by the absolute paths below.\n' "$worktree_of"
cat <<EOF
This project keeps private, git-excluded notes in $label (design, decisions, plans, reviews). Always:
- Start: use the README below, then open the plans/designs/decisions relevant to today's task. If its current state looks old or contradicts the code or recent commits, say so before relying on it. When delegating, pass the note paths the subagent needs.
- End of session, hand-off, or finished unit of work: update the README's current state, next steps and open questions, then commit inside the notes' own git (never push it). The \`work\` skill has the procedure.
- decisions.md holds only decisions that are hard to reverse or change direction or scope. Questions only the user can answer go to the README's open questions.
- Raw data (recordings, eval traces, logs, cloned repos) goes to a data folder outside the repo, chosen before the run; the notes keep conclusions and paths.
- Some search tools skip ignored folders. "Not found by search" is not "does not exist": list or grep the notes folder by path.
EOF

warn=""
if rm_t=$(mtime "$readme"); then
  age=$(( (now - rm_t) / 86400 ))
  [ "$age" -gt "$stale_days" ] && warn="$warn
- The README was last edited $age days ago."
  if [ "$kind" = repo ]; then
    me=$(git -C "$git_dir" config user.email 2>/dev/null)
    n=$(git -C "$git_dir" rev-list --count --since="@$((rm_t + 3600))" ${me:+--author="$me"} HEAD 2>/dev/null)
    case "${n:-0}" in ''|*[!0-9]*) n=0 ;; esac
    [ "$n" -gt 0 ] && warn="$warn
- $n of your commits are newer than the README. Check what changed before trusting its current state."
  fi
fi
tidy=$(grep -Eo '^[#*[:space:]-]*(Last tidy|마지막 정리)[^0-9]*[0-9]{4}-[0-9]{2}-[0-9]{2}' "$readme" 2>/dev/null | head -1 | grep -Eo '[0-9]{4}-[0-9]{2}-[0-9]{2}')
if [ -n "$tidy" ] && te=$(to_epoch "$tidy") && [ -n "$te" ]; then
  [ $(( (now - te) / 86400 )) -gt "$stale_days" ] && warn="$warn
- Last tidy was $tidy. Offer a tidy in one line; do not start it unasked."
fi
[ -n "$warn" ] && printf '\n### Possibly stale\n%s\n' "$warn"

printf '\n### %s\n%s\n' "$rel" "$body"
exit 0
