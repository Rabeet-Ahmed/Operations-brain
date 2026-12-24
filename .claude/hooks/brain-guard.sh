#!/usr/bin/env bash
# Brain guard: when CLAUDE.md says "Brain status: live", Claude may only change
# brain files that an approved proposal in system-updates/pending/ lists.
# Blocks by exiting 2; the message on stderr goes back to Claude.

input=$(cat)
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
norm() { printf '%s' "$1" | sed 's#\\#/#g; s#//*#/#g' | tr 'A-Z' 'a-z'; }
block() { echo "Brain guard: $1" >&2; exit 2; }

# Setup mode → allow everything. Anything else (live, missing, edited) → guarded.
grep -q 'Brain status: setup' "$root/CLAUDE.md" 2>/dev/null && exit 0

tool=$(printf '%s' "$input" | grep -o '"tool_name"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*"\([^"]*\)"$/\1/')

# --- Shell tools: block file changes that touch protected paths ---
if [ "$tool" = "Bash" ] || [ "$tool" = "PowerShell" ]; then
  cmd=$(norm "$(printf '%s' "$input" | grep -Eo '"command"[[:space:]]*:[[:space:]]*"([^"\\]|\\.)*"' | head -1)")
  cmd=$(printf '%s' "$cmd" | sed 's#[0-9]*>[[:space:]]*/dev/null##g; s#2>&1##g; s#>[[:space:]]*\$null##g')
  if printf '%s' "$cmd" | grep -Eq '(company/|departments/|claude\.md|change-log|system-updates/approved|system-updates/rejected|\.claude)' \
  && printf '%s' "$cmd" | grep -Eq '(>|sed -i|perl -i|(^|[^a-z])(mv|rm|cp|tee|truncate|python[0-9]*|node)([^a-z]|$)|set-content|add-content|out-file|remove-item|move-item|copy-item|new-item|rename-item)'; then
    block "brain is live. Shell commands can't change brain files. Use Edit/Write with an approved proposal."
  fi
  exit 0
fi

# --- File tools ---
path=$(printf '%s' "$input" | grep -Eo '"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*:[[:space:]]*"\(.*\)"$/\1/')
[ -z "$path" ] && exit 0
p=$(norm "$path"); r=$(norm "$root")
case "$p" in
  "$r"/*) p="${p#"$r"/}" ;;
  /*|[a-z]:/*) exit 0 ;;   # outside the brain folder: not guarded
esac
p="${p#./}"

# Proposals can always be written.
case "$p" in system-updates/pending/*) exit 0 ;; esac

# The guard itself, settings and skills can't be changed by Claude once live.
case "$p" in .claude/*) block "brain is live. .claude/ (settings, hooks, skills) is protected; a person must edit it." ;; esac

# The status line can never go back to setup or be removed.
if [ "$p" = "claude.md" ]; then
  printf '%s' "$input" | grep -q 'Brain status: setup' && block "brain is live; switching back to setup is never allowed."
  if [ "$tool" = "Write" ]; then
    printf '%s' "$input" | grep -q 'Brain status: live' || block "CLAUDE.md must keep 'Brain status: live'."
  else
    printf '%s' "$input" | grep -q 'Brain status' && block "the Brain status line can't be edited once live."
  fi
fi

# Everything else needs an approved proposal in pending/ that covers this path.
for f in "$root"/system-updates/pending/*.md; do
  [ -f "$f" ] || continue
  name=$(basename "$f" | tr 'A-Z' 'a-z')
  if grep -q '^Status: approved[[:space:]]*$' "$f"; then
    [ "$p" = "system-updates/change-log.md" ] && exit 0
    [ "$p" = "system-updates/approved/$name" ] && exit 0
    # Exact match against the "- path" lines under "## Files affected".
    tr 'A-Z' 'a-z' < "$f" | tr -d '\r`' | sed -n '/^## files affected/,/^## /p' \
      | sed -n 's#^-[[:space:]]*##p' | sed 's#\\#/#g; s#^\./##; s#[[:space:]]*$##' | grep -Fxq "$p" && exit 0
  elif grep -q '^Status: rejected[[:space:]]*$' "$f"; then
    [ "$p" = "system-updates/rejected/$name" ] && exit 0
  fi
done

block "brain is live. No approved proposal in system-updates/pending/ lists '$p'. Create one with the propose-update skill."
