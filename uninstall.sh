#!/usr/bin/env bash
#
# Removes the Claude Code parity skills from Antigravity CLI's global skills dir.
#
set -euo pipefail

TARGET_DIR="$HOME/.gemini/antigravity-cli/skills"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [ ! -d "$SRC_DIR" ]; then
  echo "Error: could not find skills/ directory next to this script." >&2
  exit 1
fi

count=0
for skill_path in "$SRC_DIR"/*/; do
  skill_name="$(basename "$skill_path")"
  dest="$TARGET_DIR/$skill_name"

  if [ -d "$dest" ]; then
    rm -rf "$dest"
    echo "Removed /$skill_name"
    count=$((count + 1))
  fi
done

echo ""
echo "Done. $count skill(s) removed from $TARGET_DIR"
