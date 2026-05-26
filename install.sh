#!/usr/bin/env bash
# Install vidr-agents to ~/.claude/agents/
# Re-run after `git pull` to update.

set -e

AGENTS_DIR="$HOME/.claude/agents"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)/agents"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: agents/ directory not found at $SOURCE_DIR"
  exit 1
fi

mkdir -p "$AGENTS_DIR"

count=0
for f in "$SOURCE_DIR"/*.md; do
  cp "$f" "$AGENTS_DIR/"
  echo "  installed: $(basename "$f")"
  count=$((count + 1))
done

echo ""
echo "Installed $count agents to $AGENTS_DIR"
echo "Claude Code will discover them automatically in the next session."
