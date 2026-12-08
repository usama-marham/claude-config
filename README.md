# claude-config

My personal Claude Code setup (skills, subagents, hooks, global rules), kept in git
so it can be reused on any machine.

## Layout
| Path | Goes to | Purpose |
|---|---|---|
| `CLAUDE.md` | `~/.claude/CLAUDE.md` | Global rules for every repo (git workflow, SDLC, conventions) |
| `settings.json` | `~/.claude/settings.json` | Permissions + hook wiring |
| `hooks/` | `~/.claude/hooks/` | Enforced rules (sync latest code, block edits on main) |
| `agents/` | `~/.claude/agents/` | Subagents (tester, reviewer) |
| `skills/` | `~/.claude/skills/` | SDLC stages as skills: start-task, analyze, plan, implement, test, pr, retro |

Repo-specific details (stack, how to run/test) stay in each repo's own `CLAUDE.md`.

## Install
- **Windows** (PowerShell, with Developer Mode on or as admin, needed for symlinks):
  `powershell -ExecutionPolicy Bypass -File .\install.ps1`
- **macOS / Linux:** `./install.sh`

Existing files in `~/.claude` are backed up to `*.bak` before linking.
Never commit secrets: keep keys in env vars or a gitignored `.env`.

## The loop
`/start-task` → `/analyze` → **you approve goal** → `/plan` → **you approve plan** →
`/implement` → `/test` (independent tester agent) → `/pr` → **you review & merge** → `/retro`
