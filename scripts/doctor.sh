#!/usr/bin/env bash
set -u
source "$(dirname "$0")/activate.sh"
printf 'GameForge: %s\nCache: %s\n' "$GAMEFORGE_HOME" "$GAMEFORGE_CACHE"
for c in git node npm python3 blender godot sculta geomeshy gltfpack gltf-transform gltf2ozz cmake ninja material-maker effekseer godot-voxel adb java; do
  if command -v "$c" >/dev/null; then printf 'FOUND %-17s %s\n' "$c" "$(command -v "$c")"; else printf 'MISSING %s\n' "$c"; fi
done
for s in blender cad-pzfreo cad-fingerskier clay unity; do
  [[ ! -x "$GAMEFORGE_CACHE/python/$s/bin/python" ]] || printf 'FOUND python environment %s\n' "$s"
done
[[ ! -f "$GAMEFORGE_CACHE/src/Coding-Solo__godot-mcp/build/index.js" ]] || echo 'FOUND Godot MCP entry point'
[[ ! -d "$GAMEFORGE_CACHE/prefix/lib" ]] || ls "$GAMEFORGE_CACHE/prefix/lib" | grep -E 'Jolt|Recast|FastNoise|meshoptimizer|ozz' || true
if [[ -d "$GAMEFORGE_CACHE/web/node_modules" ]]; then
 (cd "$GAMEFORGE_CACHE/web" && node --input-type=module -e 'import * as THREE from "three"; import {Effect} from "effect"; console.log("PASS Three.js",THREE.REVISION,"Effect",Effect.runSync(Effect.succeed(42)))') || echo "FAIL web import"
fi
if command -v nvidia-smi >/dev/null && nvidia-smi -L; then echo 'GPU detected; inference unverified'; else echo 'GPU not detected'; fi
[[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] && echo 'Display configured; GUI unverified' || echo 'No display configured'
echo 'Presence checks are not full editor/device/model tests.'
