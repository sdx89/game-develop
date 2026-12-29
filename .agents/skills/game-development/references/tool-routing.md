# Tool routing: what, where, when, why
| Need | Tool and trigger | Avoid when |
|---|---|---|
| 2D casual or puzzle | Existing engine, Godot 2D or lightweight Canvas/TypeScript; Phaser can be added if needed | 3D stack adds no value |
| Web 3D | Three.js + TypeScript + Vite for interactive rendering; React Three Fiber/Drei if React is already useful | Simple 2D; unnecessary React refactor |
| Complex state | Effect-TS for asynchronous typed services, resource lifecycle and errors | Pure puzzle arithmetic; ordinary TS is simpler |
| Native Android/desktop | Godot, Godot MCP and headless testing; Android SDK/export templates only when target requires them | No migration simply because installed |
| Unity | Unity MCP only with a working Unity editor and authorized license | Server alone or headless Linux without an editor |
| Original stylized assets | Sculta, GeoMeshy for modular/generated GLB; Blender for rigging, modeling, animation | Generic or copied placeholder art |
| Precision geometry | build123d and CAD MCP for mechanics, measured props, STEP/STL | Organic shapes |
| Real-time rigid body physics | Built-in engine physics first; Jolt for native custom integration | Deterministic balance/puzzle rules |
| NPC navigation | Engine navigation or Recast/Detour | No agents needing paths |
| Large terrain | Terrain3D (Godot), FastNoise2 for procedural terrain/noise | Small contained puzzle scenes |
| Editable voxel worlds | Godot Voxel, matched custom engine version | Non-voxel levels |
| Splat scenes | Spark for supported Gaussian splats | Standard GLB scenes; mobile performance constraints |
| Skeletal runtime | Ozz for custom native runtime; normal engine animation otherwise | Ordinary animation clips |
| Shaders/rendering | Engine shaders; The Forge only for custom native renderer | Normal games |
| Textures/VFX | Material Maker for procedural PBR; Effekseer or engine particles as compatible | Gratuitous effects |
| Image to 3D | TRELLIS.2, Hunyuan3D, Dreamers, PixelArtistry (GPU and terms preflight) | No GPU or unverified model/runtime |
| CPU mesh cleanup | Clay, meshoptimizer, gltfpack, glTF Transform | Avoid compromising silhouettes |
| Audio | Sound tool for original music/ambience if available; ZzFX for lightweight procedural effects | Never reconstruct protected tracks |
| UI | Relevant Emil Kowalski, Taste, Hairline, Impeccable, Hallmark, Astryx, 21st and other design skills only when applicable | Do not copy proprietary interfaces or install everything into game |
| API/networked games | Existing stack; authenticate, validate server authority; latency and sync tests | Don't introduce a backend for offline puzzles |
| QA | Browser/headless game tests, screenshots and mobile tests; GitHub for review | Compilation alone is insufficient |

Profiles: core (web + Sculta + browser support + Godot/Blender), sources (all pinned sources and legacy design packs), native (five C++ libraries), assets (GeoMeshy and CPU Clay), mcp (Godot/Blender/CAD/Unity bridges), extras (release tools and workflows), all (CPU-compatible combined). GPU inference, Unity Editor, Android SDK and desktop usage are conditional, not promised. Keep the game's own lockfiles authoritative.
