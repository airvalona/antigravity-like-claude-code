#!/usr/bin/env bash
#
# Installs the Claude Code parity skills globally for Antigravity CLI.
# Copies each skills/<name>/SKILL.md into the CLI's global skills directory
# so they're available as /name commands in every project.
#
set -euo pipefail

TARGET_DIR="$HOME/.gemini/antigravity-cli/skills"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

if [ ! -d "$SRC_DIR" ]; then
  echo "Error: could not find skills/ directory next to this script." >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

count=0
for skill_path in "$SRC_DIR"/*/; do
  skill_name="$(basename "$skill_path")"
  dest="$TARGET_DIR/$skill_name"

  if [ -e "$dest" ]; then
    echo "Skipping '$skill_name' — already exists at $dest (remove it first to reinstall)."
    continue
  fi

  cp -r "$skill_path" "$dest"
  echo "Installed /$skill_name -> $dest"
  count=$((count + 1))
done

echo ""
echo "Done. $count skill(s) installed to $TARGET_DIR"
echo "Start (or restart) Antigravity CLI, then run /skills to confirm they're loaded."
