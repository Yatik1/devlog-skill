#!/usr/bin/env bash
# Install the devlog skill for Claude Code (all projects on this machine).
# Usage: ./install.sh          → symlink (updates with `git pull`)
#        ./install.sh --copy   → plain copy
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/devlog"
DEST="$HOME/.claude/skills/devlog"

mkdir -p "$HOME/.claude/skills"
if [ -e "$DEST" ] || [ -L "$DEST" ]; then
  BACKUP="$HOME/.claude/devlog-skill.backup.$(date +%Y%m%d%H%M%S)"   # outside skills/ so it is not loaded twice
  echo "Existing $DEST found → moving to $BACKUP"
  mv "$DEST" "$BACKUP"
fi

if [ "${1:-}" = "--copy" ]; then
  cp -R "$SRC" "$DEST"
  echo "Copied devlog skill to $DEST"
else
  ln -s "$SRC" "$DEST"
  echo "Linked $DEST → $SRC (run 'git pull' here to update)"
fi
echo "Done. Start a new Claude Code session and type /devlog."
