#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/activate.sh"
r="$GAMEFORGE_CACHE"
s="$r/src"
mkdir -p "$r/checks"
cd "$r/checks"
build_demo() {
 cd "$1"
 if [[ -f package-lock.json ]]; then npm ci --ignore-scripts; else npm install --ignore-scripts; fi
 npm run build
 test -s dist/index.html
}
case "$1" in
 godot|terrain|voxel)
   work="$(mktemp -d "$PWD/engine.XXXXXXXX")"
   cd "$work"
   echo 'config_version=5' > project.godot
   engine=godot
   class=Node3D
   if [[ "$1" == terrain ]]; then
     class=Terrain3D
     cp -r "$r/releases/terrain/addons" .
     mkdir -p .godot
     echo res://addons/terrain_3d/terrain.gdextension > .godot/extension_list.cfg
   elif [[ "$1" == voxel ]]; then class=VoxelTerrain; engine=godot-voxel; fi
   cat > check.gd <<GD
extends SceneTree
func _initialize():
    var scene = Node3D.new()
    root.add_child(scene)
    await process_frame
    var valid = ClassDB.class_exists("$class") and scene.is_inside_tree()
    print("GameForge $class ",valid)
    quit(0 if valid else 1)
GD
   timeout 45 "$engine" --headless --path . --script check.gd | tee output.log
   grep -F "GameForge $class true" output.log
   ;;
 blender) blender -b --factory-startup --python-exit-code 1 --python-expr 'import bpy; bpy.ops.mesh.primitive_cube_add(); assert len(bpy.context.object.data.vertices)==8' ;;
 native)
   p="$r/prefix"
   c++ -std=c++17 -I"$p/include" -I"$p/include/recastnavigation" "$GAMEFORGE_HOME/scripts/native-smoke.cpp" -L"$p/lib" -lmeshoptimizer -lRecast -lFastNoise -pthread -o native-test
   ./native-test
   test -s "$p/lib/libJolt.a"
   test -s "$p/lib/libozz_animation_r.a"
   gltf2ozz --version
   ;;
 assets)
   for ext in glb obj stl; do
     geomeshy eval 'box(1, 0.6, 0.08).named("plate")' -o "plate.$ext"
     test -s "plate.$ext"
   done
   geomeshy check plate.glb > geometry.json
   python3 -c 'import json; assert json.load(open("geometry.json"))["ok"]'
   "$r/python/clay/bin/python" -c 'import clay.postprocess, trimesh; m=trimesh.creation.icosphere(); assert len(m.simplify_quadric_decimation(face_count=100).faces)<=100'
   ;;
 workflows)
   "$r/python/clay/bin/python" - <<'PY'
from pathlib import Path
from PIL import Image
import json,os
root=Path(os.environ['GAMEFORGE_CACHE'])/'comfyui'
files=list((root/'workflows').glob('PixelArtistry_Print*.json'))
assert len(files)==5
for f in files:
    assert json.loads(f.read_text())
Image.open(root/'input/dragon_front.png').verify()
PY
   ;;
 shader-cli)
   printf '%s\n' '#!/usr/bin/env bash' 'exec python3 "$(dirname "$0")/../src/ConfettiFX__The-Forge/Common_3/Tools/ForgeShadingLanguage/fsl.py" "$@"' > "$r/bin/forge-fsl"
   chmod +x "$r/bin/forge-fsl"
   forge-fsl --help
   ;;
 coin)
   if [[ ! -e "$r/coin-scroll" ]]; then
     (cd "$r" && python3 "$s/tsogjavklann__awwwards-3d/scripts/init_project.py" coin-scroll --template coin-scroll --framework vite)
   fi
   build_demo "$r/coin-scroll" ;;
 architecture) build_demo "$s/lhlGitHub__threejs-architecture-effects/assets/starter" ;;
 studio) build_demo "$s/LucasLuchetta__GeoMeshy/studio" ;;
 explorer) build_demo "$s/dreamers-laboratory__image-to-3d-pipeline/05-web-explorer" ;;
 *) exit 2 ;;
esac
