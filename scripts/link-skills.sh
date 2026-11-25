#!/usr/bin/env bash
# Links every skill in skills/<bucket>/<skill> into ~/.claude/skills, so a `git pull` keeps them
# current. For working on the skills; users install the plugin instead.
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$HOME/.claude/skills"
for skill in "$repo"/skills/*/*/; do
  name="$(basename "$skill")"
  ln -sfn "${skill%/}" "$HOME/.claude/skills/$name"
  echo "linked $name"
done
