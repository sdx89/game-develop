#!/usr/bin/env bash
# Run every independent check even after a failed installation.
set -eu
source "$(dirname "$0")/activate.sh"
cd "$GAMEFORGE_HOME"
umask 077
mkdir -p "$GAMEFORGE_CACHE/logs"
status="$GAMEFORGE_CACHE/status.tsv"
printf 'check\tresult\tlog\n' > "$status"
failed=0
check() {
 local name="$1" result log="$GAMEFORGE_CACHE/logs/$1.log"
 shift
 echo "Checking $name"
 if "$@" >"$log" 2>&1; then result=PASS
 else result=FAILED; failed=1; tail -n 6 "$log" >&2; fi
 printf '%s\t%s\t%s\n' "$name" "$result" "$log" >> "$status"
}
uname -sm
df -h "$GAMEFORGE_CACHE"
if [[ $# == 0 ]]; then set -- core sources native assets mcp extras demos; fi
for group in "$@"; do
 case "$group" in
 core|sources|native|assets|mcp|extras)
   check "install-$group" bash scripts/setup.sh "$group"
   ;;
 demos) ;;
 *) echo "Unknown profile $group" >&2; exit 2;;
 esac
 case "$group" in
 core)
   check smoke bash scripts/smoke.sh
   check browser node scripts/browser.mjs
   check godot-scene bash scripts/probe.sh godot
   check blender-mesh bash scripts/probe.sh blender
   ;;
 sources)
   check index python3 scripts/index-skills.py
   check router test -s "$GAMEFORGE_CACHE/src/gamedev-skills__awesome-gamedev-agent-skills/router/SKILL.md"
   ;;
 native) check native-link bash scripts/probe.sh native ;;
 assets) check geometry bash scripts/probe.sh assets ;;
 mcp)
   check config python3 scripts/mcp-config.py
   for server in godot blender cad-pzfreo cad-fingerskier unity geomeshy; do
     check "bridge-$server" timeout 60 "$GAMEFORGE_CACHE/python/blender/bin/python" scripts/bridge.py "$server"
   done
   ;;
 extras)
   for tool in terrain voxel workflows shader-cli; do check "$tool" bash scripts/probe.sh "$tool"; done
   ;;
 demos)
   for demo in coin architecture studio explorer; do check "$demo" bash scripts/probe.sh "$demo"; done
   ;;
 esac
done
cat "$status"
echo "Review WORKFLOW.md for manual checks including real devices, editor sockets, GPU and host skill discovery."
exit "$failed"
