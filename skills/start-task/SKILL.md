---
name: start-task
description: Start a new task. Syncs the latest default branch and creates a feature branch. Use at the beginning of any new piece of work.
---
1. Ensure the working tree is clean. If not, stop and ask me what to do.
2. `git fetch --all --prune`, switch to the default branch, `git pull --ff-only`.
3. Create a branch: `feature/<slug>` (or `fix/<slug>` for bugs), slug from the ticket ID or task title.
4. Create `.claude/tasks/<slug>.md` in the repo (gitignored locally if needed) to hold the
   requirement, analysis, and plan for this task.
5. Confirm the branch name and the base commit.
