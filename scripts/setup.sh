#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/activate.sh"
mkdir -p "$GAMEFORGE_CACHE"/{bin,python,src,releases}
profile="${1:-core}"
fetch() { "$GAMEFORGE_HOME/scripts/fetch-sources.sh" "$@"; }
npm_locked() {
 local group="$1"
 mkdir -p "$GAMEFORGE_CACHE/$group"
 for f in package.json package-lock.json; do
   if [[ -e "$GAMEFORGE_CACHE/$group/$f" ]] && ! cmp -s "$GAMEFORGE_HOME/$group/$f" "$GAMEFORGE_CACHE/$group/$f"; then
     echo "Existing lock differs; use a fresh cache to avoid overwriting: $group" >&2; return 1
   fi
   [[ -e "$GAMEFORGE_CACHE/$group/$f" ]] || cp "$GAMEFORGE_HOME/$group/$f" "$GAMEFORGE_CACHE/$group/$f"
 done
 if [[ ! -f "$GAMEFORGE_CACHE/$group/.gameforge-npm-ready" || ! -d "$GAMEFORGE_CACHE/$group/node_modules" ]]; then
   (cd "$GAMEFORGE_CACHE/$group" && npm ci --ignore-scripts)
   touch "$GAMEFORGE_CACHE/$group/.gameforge-npm-ready"
 fi
}
venv_install() {
 local name="$1"; shift
 local v="$GAMEFORGE_CACHE/python/$name"
 [[ -x "$v/bin/python" ]] || python3 -m venv "$v"
 "$v/bin/python" -m pip install "$@"
}
download_release() {
 local url="$1" archive="$2" dest="$3"
 if [[ ! -f "$archive" ]]; then
   curl -fL --retry 2 --cacert "$GIT_SSL_CAINFO" "$url" -o "$archive.part"
   mv "$archive.part" "$archive"
 fi
 if [[ ! -d "$dest" ]]; then
   mkdir -p "$dest.partial"
   case "$archive" in
     *.zip) unzip -q "$archive" -d "$dest.partial";;
     *.tar.gz) tar -xzf "$archive" -C "$dest.partial";;
     *) return 2;;
   esac
   mv "$dest.partial" "$dest"
 fi
}
core() {
 for c in node npm python3 git; do command -v "$c" >/dev/null || { echo "Required runtime missing: $c" >&2; return 1; }; done
 npm_locked web
 npm_locked sculta
 npm_locked design
 (cd "$GAMEFORGE_CACHE/web" && node --input-type=module -e 'import * as T from "three"; import {Effect} from "effect"; console.log("Three",T.REVISION,"Effect",Effect.runSync(Effect.succeed(42)))')
 sculta --version
 if ! command -v blender >/dev/null; then echo 'Blender missing: install from trusted distro packages or official Blender release in cloud setup'; fi
 if ! command -v godot >/dev/null; then
   [[ "$(uname -m)" == x86_64 ]] || { echo 'Install Godot for this architecture separately'; return 1; }
   download_release https://github.com/godotengine/godot/releases/download/4.8-stable/Godot_v4.8-stable_linux.x86_64.zip "$GAMEFORGE_CACHE/releases/godot.zip" "$GAMEFORGE_CACHE/releases/godot"
   ln -sfn "$GAMEFORGE_CACHE/releases/godot/Godot_v4.8-stable_linux.x86_64" "$GAMEFORGE_CACHE/bin/godot"
 fi
 godot --version
}
sources() {
 fetch
 python3 "$GAMEFORGE_HOME/scripts/index-skills.py"
}
native() {
 fetch zeux/meshoptimizer recastnavigation/recastnavigation jrouwe/JoltPhysics Auburn/FastNoise2 guillaumeblanc/ozz-animation
 venv_install build-tools cmake==4.5.2 ninja==1.13.2
 "$GAMEFORGE_HOME/scripts/build-native.sh"
}
assets() {
 fetch LucasLuchetta/GeoMeshy OpenX-Inc/clay
 venv_install clay "$GAMEFORGE_CACHE/src/OpenX-Inc__clay[postprocess]"
 if command -v cargo >/dev/null; then
   (cd "$GAMEFORGE_CACHE/src/LucasLuchetta__GeoMeshy" && cargo build --locked --release -p geomeshy-cli --jobs "${GAMEFORGE_JOBS:-2}")
   ln -sfn "$GAMEFORGE_CACHE/src/LucasLuchetta__GeoMeshy/target/release/geomeshy" "$GAMEFORGE_CACHE/bin/geomeshy"
   geomeshy --version
 else echo 'Rust cargo missing: GeoMeshy source ready, install Rust stable to compile'; fi
}
mcp() {
 fetch Coding-Solo/godot-mcp ahujasid/mcp-for-blender pzfreo/build123d-mcp fingerskier/build123d-claude-plugin CoplayDev/unity-mcp
 (cd "$GAMEFORGE_CACHE/src/Coding-Solo__godot-mcp" && npm ci --ignore-scripts && npm run build)
 venv_install blender "$GAMEFORGE_CACHE/src/ahujasid__mcp-for-blender" mcp==1.30.0
 venv_install cad-pzfreo "$GAMEFORGE_CACHE/src/pzfreo__build123d-mcp"
 venv_install cad-fingerskier "$GAMEFORGE_CACHE/src/fingerskier__build123d-claude-plugin" mcp==1.30.0
 venv_install unity "$GAMEFORGE_CACHE/src/CoplayDev__unity-mcp/Server"
 mkdir -p "$GAMEFORGE_CACHE/blender-profile/scripts/addons"
 cp "$GAMEFORGE_CACHE/src/ahujasid__mcp-for-blender/addon.py" "$GAMEFORGE_CACHE/blender-profile/scripts/addons/gameforge_blender_mcp.py"
 python3 "$GAMEFORGE_HOME/scripts/mcp-config.py"
}
extras() {
 fetch TokisanGames/Terrain3D Zylann/godot_voxel RodZill4/material-maker effekseer/Effekseer ConfettiFX/The-Forge pixelartistry/PixelArtistry-Image-to-3D-Print dreamers-laboratory/image-to-3d-pipeline microsoft/TRELLIS.2 Tencent-Hunyuan/Hunyuan3D-2.1
 local r="$GAMEFORGE_CACHE/releases"
 [[ "$(uname -m)" == x86_64 && "$(uname -s)" == Linux ]] || { echo 'Desktop releases need an alternate platform-specific build'; return 1; }
 download_release https://github.com/TokisanGames/Terrain3D/releases/download/v1.1.0-stable/Terrain3D_v1.1.0-stable.zip "$r/terrain.zip" "$r/terrain"
 download_release https://github.com/Zylann/godot_voxel/releases/download/v1.7/godot.linuxbsd.editor.x86_64.zip "$r/voxel.zip" "$r/voxel"
 download_release https://github.com/RodZill4/material-maker/releases/download/1.8/material_maker_1_8_linux.tar.gz "$r/material-maker.tar.gz" "$r/material-maker"
 download_release https://github.com/effekseer/Effekseer/releases/download/1808/Effekseer1.80.8Linux.zip "$r/effekseer.zip" "$r/effekseer"
 ln -sfn "$r/voxel/godot.linuxbsd.editor.x86_64" "$GAMEFORGE_CACHE/bin/godot-voxel"
 ln -sfn "$r/material-maker/material_maker_1_8_linux/material_maker.x86_64" "$GAMEFORGE_CACHE/bin/material-maker"
 ln -sfn "$r/effekseer/Effekseer1.80.8Linux/Tool/Effekseer" "$GAMEFORGE_CACHE/bin/effekseer"
 mkdir -p "$GAMEFORGE_CACHE/comfyui/"{workflows,input}
 cp "$GAMEFORGE_CACHE/src/pixelartistry__PixelArtistry-Image-to-3D-Print/workflows/"*.json "$GAMEFORGE_CACHE/comfyui/workflows/"
 cp "$GAMEFORGE_CACHE/src/pixelartistry__PixelArtistry-Image-to-3D-Print/examples/dragon_front.png" "$GAMEFORGE_CACHE/comfyui/input/"
 echo 'GPU models, Unity Editor and Android SDK intentionally not downloaded; GUI and inference require separate checks.'
}
case "$profile" in
 core|sources|native|assets|mcp|extras) "$profile";;
 all) core; sources; native; assets; mcp; extras;;
 *) echo "Usage: $0 core|sources|native|assets|mcp|extras|all" >&2; exit 2;;
esac
"$GAMEFORGE_HOME/scripts/doctor.sh"
