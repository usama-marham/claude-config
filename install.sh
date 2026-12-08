#!/usr/bin/env bash
# Links this repo's config into ~/.claude (macOS / Linux)
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.claude"
mkdir -p "$TARGET"
for name in CLAUDE.md settings.json hooks agents skills; do
  dst="$TARGET/$name"
  if [ -L "$dst" ]; then rm "$dst"
  elif [ -e "$dst" ]; then mv "$dst" "$dst.bak"; echo "Backed up $name -> $name.bak"; fi
  ln -s "$REPO/$name" "$dst" && echo "Linked $name"
done
chmod +x "$REPO"/hooks/*.sh
echo "Done. Restart Claude Code to pick up the config."
