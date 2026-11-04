#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
target="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$target"

for skill in "$repo"/skills/*/; do
  name="$(basename "$skill")"
  link="$target/$name"
  if [ -L "$link" ]; then
    rm "$link"
  elif [ -e "$link" ]; then
    echo "skip $name: $link exists and is not a symlink (move it away first)"
    continue
  fi
  ln -s "${skill%/}" "$link"
  echo "linked $name -> $link"
done
