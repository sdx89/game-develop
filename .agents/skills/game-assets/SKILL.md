---
name: game-assets
description: Design and produce original game art, 3D characters, scenery, props, GLB models, UVs, game-ready materials, cinematic camera, animations, audio and effects; use when adding or refining gameplay visuals.
---
# Game assets
- Establish the intended silhouette, palette, material language and mobile framing. Prefer user-provided approved assets. Use original art and avoid copying specific protected game assets.
- Use Sculta or GeoMeshy for procedural stylized GLB, Blender for detailed modeling/rigging/animation, build123d for dimensioned geometry. Test tool availability. Use actual GPU image-to-3D only if supported and approved; default to CPU modeling when unavailable.
- Set scale, origin, forward/up, consistent names and materials. Inspect renders at gameplay camera and multiple angles. Check animation clips, bind pose, bounding boxes and collision separately. Use PBR materials and purposeful lighting; preserve readable hit targets and contrast.
- For cinematic cameras, balance focal length and distance, composition, depth, quiet motion and reveal timing; avoid excessive zoom, bloom or movement while playing.
- Use Material Maker or engine materials, Effekseer or native particles; choose effects that communicate state rather than clutter.
- Export and validate GLB when applicable. Use gltfpack/glTF Transform/Clay to optimize a copy, compare silhouette, normals, UVs and animation, and retain editable originals.
- For original music use the Sound tool if available unless the project's creative workflow specifies another method. Use procedural sound effects only where appropriate. No unapproved paid generation or model downloads.
