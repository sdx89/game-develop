#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/activate.sh"
mkdir -p "$GAMEFORGE_CACHE/prefix" "$GAMEFORGE_CACHE/native-build"
build() {
 local name="$1" repo="$2"; shift 2
 cmake -S "$GAMEFORGE_CACHE/src/$repo" -B "$GAMEFORGE_CACHE/native-build/$name" -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$GAMEFORGE_CACHE/prefix" "$@"
 cmake --build "$GAMEFORGE_CACHE/native-build/$name" --parallel "${GAMEFORGE_JOBS:-2}"
 cmake --install "$GAMEFORGE_CACHE/native-build/$name"
}
build meshoptimizer zeux__meshoptimizer -DMESHOPT_BUILD_GLTFPACK=ON
build recast recastnavigation__recastnavigation -DRECASTNAVIGATION_DEMO=OFF -DRECASTNAVIGATION_TESTS=OFF -DRECASTNAVIGATION_EXAMPLES=OFF
build jolt jrouwe__JoltPhysics/Build -DTARGET_UNIT_TESTS=OFF -DTARGET_HELLO_WORLD=OFF -DTARGET_PERFORMANCE_TEST=OFF -DTARGET_SAMPLES=OFF -DTARGET_VIEWER=OFF -DINTERPROCEDURAL_OPTIMIZATION=OFF -DGENERATE_DEBUG_SYMBOLS=OFF
build fastnoise Auburn__FastNoise2 -DFASTNOISE2_TOOLS=OFF -DFASTNOISE2_TESTS=OFF
build ozz guillaumeblanc__ozz-animation -Dozz_build_fbx=OFF -Dozz_build_samples=OFF -Dozz_build_howtos=OFF -Dozz_build_tests=OFF
