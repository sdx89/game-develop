#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/activate.sh"
cd "$GAMEFORGE_CACHE/web"
node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import * as THREE from 'three';
import {Effect} from 'effect';
import React from 'react';
import {Canvas} from '@react-three/fiber';
import {PerspectiveCamera} from '@react-three/drei';
assert.equal(Effect.runSync(Effect.succeed(42)),42);
const geometry=new THREE.BoxGeometry(1,1,1);
assert.equal(geometry.index.count,36);
assert.ok(React && Canvas && PerspectiveCamera);
console.log('PASS web imports and geometry');
JS
sculta --version
godot --version
if command -v blender >/dev/null; then
 blender -b --factory-startup --python-expr 'import bpy; bpy.ops.mesh.primitive_cube_add(); assert len(bpy.context.object.data.vertices)==8; print("PASS Blender geometry")'
else echo 'SKIP Blender (not installed)'; fi
echo 'Smoke passed; actual game rendering, export and input still require project-level checks.'
