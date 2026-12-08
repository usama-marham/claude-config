#!/usr/bin/env bash
# Runs at the start of every Claude Code session. Output is shown to Claude as context.
# Syncs with the remote and, if safe, fast-forwards the default branch.
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

git fetch --all --prune --quiet 2>/dev/null
default=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##')
default=${default:-main}
branch=$(git branch --show-current)

if [ "$branch" = "$default" ] && [ -z "$(git status --porcelain)" ]; then
  git pull --ff-only --quiet && echo "Synced $default with origin (latest code)."
else
  behind=$(git rev-list --count HEAD..origin/"$default" 2>/dev/null || echo "?")
  echo "On branch '$branch' (default: '$default', $behind commits behind origin/$default)."
  echo "For a new task, run /start-task to branch from the latest $default."
fi
exit 0
