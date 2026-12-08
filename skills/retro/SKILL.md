---
name: retro
description: Self-improvement after a task or PR review. Captures lessons into CLAUDE.md files and skills.
---
Look at what happened in this task: my corrections, PR review comments, test failures,
anything you got wrong or had to redo.

For each lesson, propose where it belongs:
- Applies to every repo → `~/.claude/CLAUDE.md` under "Learnings" (this is the claude-config repo).
- Repo-specific → that repo's `CLAUDE.md`.
- A step in the process should change → the relevant skill in `~/.claude/skills/`.

Show me the proposed edits as a diff. Apply only after I approve. Keep each lesson one line.
