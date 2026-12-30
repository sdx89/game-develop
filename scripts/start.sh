#!/usr/bin/env bash
set -eu
source "$(dirname "$0")/activate.sh"
target="$(cd "${1:-$PWD}" && pwd -P)"
echo "Target $target"
if [[ "$target" == "$GAMEFORGE_HOME" ]]; then echo "Toolkit checkout. Use a separate directory for game work."
else
 for file in AGENTS.md README.md progress.md package.json project.godot native/project.godot ProjectSettings/ProjectVersion.txt Cargo.toml CMakeLists.txt; do
   if [[ -f "$target/$file" ]]; then echo "Inspect $target/$file"; fi
 done
fi
if [[ -f "$GAMEFORGE_CACHE/status.tsv" ]]; then cat "$GAMEFORGE_CACHE/status.tsv"; fi
echo "Use $GAMEFORGE_HOME/WORKFLOW.md Mode B and $GAMEFORGE_HOME/.agents/skills/game-development/references/tool-routing.md"
bash "$GAMEFORGE_HOME/scripts/doctor.sh"
