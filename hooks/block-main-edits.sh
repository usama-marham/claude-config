#!/usr/bin/env bash
# PreToolUse hook: blocks file edits while on the default branch.
# Exit code 2 = block the tool call and show the message to Claude.
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
branch=$(git branch --show-current)
case "$branch" in
  main|master|develop)
    echo "Blocked: you're on '$branch'. Create a branch first (run /start-task)." >&2
    exit 2 ;;
esac
exit 0
