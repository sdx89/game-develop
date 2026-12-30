# GameForge environment and production workflow

## Mode A · Build the reusable environment once

Act as my game development infrastructure engineer. Prepare a private, reusable environment called GameForge Studio. Work through the steps below, install compatible tools, correct recoverable errors, rerun checks and identify precise blockers. Do not build a game during setup. My default budget is zero additional spending. Preserve existing projects, configuration, credentials and working installations. Keep game repositories separate from the toolkit. Do not upload private content or push changes to public repositories without authorization.

### 1. Establish the baseline

Locate the toolkit checkout from its Git remote and files. If missing, use the authorized GitHub connection to check out https://github.com/sdx89/game-develop in a separate directory. Inspect current HEAD, status, README.md, AGENTS.md, START.md, scripts, lockfiles and the three local skills. Respect existing changes. Reference snapshot 89f16d2 has 24 files and 37 pinned sources. Compare any newer version before applying this checklist.

Check OS, architecture, available disk and RAM, CPU, GPU model, driver, free VRAM, display, permissions, network policy, executable paths and tool versions. Check Node, npm, Python with venv, Git, curl, unzip, C/C++ compiler, CMake, Ninja, Rust/Cargo, Blender, Godot, Chromium, FFmpeg, Java and Android SDK. Reuse compatible installations. Historical reference versions include Node 24, Python 3.12, Godot 4.8, Blender 4.3.2 and Sculta 0.4.7. Respect each game's own lockfile and engine version. Use official distributions, verify release checksums where available and avoid storing tokens in source or logs.

### 2. Configure installation

Run bash scripts/cloud-install.sh in the toolkit root. See README.md for recovery. Use the private status log as the starting point for all remaining checks. Resolve each compatible gap below and rerun its checks. Capture the tested commands in the environment install configuration.

### 3. Close the gaps in the repository snapshot

| What the snapshot does | Completion required |
|---|---|
| Checks Blender and runs Godot --version | Provision missing compatible editors. Test real headless geometry and a disposable Godot scene. |
| Fetches source and writes skills-index.tsv | Verify the game router, expose applicable skills in supported scope, preserve references, resolve collisions and prove discovery in a fresh task. |
| Installs web dependencies | Build both starters and Dreamers explorer. Render actual browser frames, then check the image-generation skill separately. |
| Builds libraries and stages release archives | Link test programs, expose conversion commands and Forge FSL, compile a shader and test both terrain classes. |
| Generates mcp.generated.json and copies an addon | Configure supported hosts without overwrites, enable the addon in an isolated profile and verify real calls. Check live editor connections separately. |
| Builds GeoMeshy CLI only if Cargo is present | Verify Cargo, Studio, all export formats, mesh checks, modeling skill and MCP. |
| Stages GPU sources and copies workflows | Parse the five JSON files and decode the image. Keep inference deferred as specified below. |
| Provides basic smoke tests | Add browser rendering, device readiness, native, CAD and integration tests. A version string alone proves only that a binary starts. |

### 4. Original seven-section installation specification

Execute the following original requirements as part of Mode A. Keep the resulting evidence in the private environment. A short setup report is appropriate here. Routine game tasks do not need new setup reports.

3D AND GAME DEVELOPMENT SETUP

Set up the toolkit below in the environment you can access. Start by checking the OS, free disk, installed editors, GPU and VRAM. Reuse existing installations and preserve project files and configuration. Use official sources. Install supported tools and make the CLI tools and skills available to the current user where supported. Add editor integrations only to the projects that need them.

GPU tools are optional. By default, stage the GPU source and workflow files and skip CUDA runtimes and model weights until I ask to use them. The PixelArtistry workflow requires a compatible Windows ComfyUI setup and NVIDIA GPU for its documented install. Linux Cloud installations do not install programs on my Windows PC.

Carry out all sections unless I name specific sections. Verify each compatible tool with a build, import, export or MCP call. Save a setup report with source, version, install path, launch command and verification status. For anything pending, give the exact hardware, editor, credential or dependency needed.

1. WEB 3D LIBRARIES AND DEMOS

Set up Web 3D in this workspace. Install three, react, react-dom, @react-three/fiber, @react-three/drei, and @sparkjsdev/spark with compatible npm versions. Use mrdoob/three.js, pmndrs/react-three-fiber, pmndrs/drei, and sparkjsdev/spark as the official sources. Download tsogjavklann/awwwards-3d and lhlGitHub/threejs-architecture-effects, install their agent skills, and build the coin-scroll and architecture starters. Verify the packages and demo builds. Record their local launch commands.

2. CORE AGENT SKILL PACKS AND CODE-DRIVEN IMAGES

Download and install the skills from CloudAI-X/threejs-skills, FreekHeijting/Three.js-Claude-Skill-Package, hassancs91/claude-image-generation, Jeffallan/claude-skills, and gamedev-skills/awesome-gamedev-agent-skills, including its router. Preserve each skill's references, scripts and assets. Install for the active agent with user-wide scope where supported, preserve any existing entries, and report name collisions. Set up the key-free Pillow and headless Three.js image paths from Claude Image Generation. Match Node to the supplied WebGL binary if needed. Render one test PNG and list the installed skill names and paths. Leave optional API-backed features pending unless credentials are already configured for them.

3. EDITOR MCP, BLENDER SKILLS, AND CAD

Install ahujasid/mcp-for-blender, arjun988/blender-skills (full pack), CoplayDev/unity-mcp, Coding-Solo/godot-mcp, pzfreo/build123d-mcp and fingerskier/build123d-claude-plugin. Install Blender's add-on where Blender is available. Keep the two build123d servers in separate Python environments with the upstream-compatible MCP SDK for each. Add project-scoped MCP entries without replacing existing servers. Verify the Godot version through MCP and test CAD with a box, a STEP/STL export and two rendered views. Verify the Blender add-on and server, and connect Unity only when an Editor and project are available.

4. NATIVE GAME DEVELOPMENT PACKAGES AND EDITOR ADD-ONS

Install jrouwe/JoltPhysics, TokisanGames/Terrain3D, Zylann/godot_voxel, recastnavigation/recastnavigation, Auburn/FastNoise2, zeux/meshoptimizer, RodZill4/material-maker, ConfettiFX/The-Forge, guillaumeblanc/ozz-animation and effekseer/Effekseer. Build the native libraries into a shared user-owned prefix and make that prefix available to CMake. Use compatible Godot releases and verify the Terrain3D and VoxelTerrain classes in a disposable project. Install the editors and the gltfpack, gltf2ozz and Forge shader commands. Verify native linking, a sample conversion, and a shader build. Build The Forge engine samples only when their documented platform toolchain is available.

5. CPU ASSET GENERATION AND MESH PROCESSING

Install LucasLuchetta/GeoMeshy, OpenX-Inc/clay, and dreamers-laboratory/image-to-3d-pipeline. Install GeoMeshy's CLI and browser Studio, building from source if the release binary is incompatible with the OS. Make its bundled modeling skill available to the active agent. Verify an example GLB, OBJ and STL export plus the Studio and MCP entry points. Install Clay with its CPU postprocess extra and verify simplification and FBX export if Blender is available. Build the Dreamers explorer with the sample GLB. Leave reconstruction and model downloads pending on a CPU-only machine.

6. OPTIONAL GPU IMAGE-TO-3D MODELS

Set up microsoft/TRELLIS.2 and Tencent-Hunyuan/Hunyuan3D-2.1 only for the model and mode I request. Verify NVIDIA GPU, driver, free VRAM and free disk, then follow the official setup and weights instructions for that revision in separate environments. TRELLIS.2's standalone setup calls for at least 24 GB VRAM. For Hunyuan3D 2.1 use shape-only on a machine that meets its approximately 10 GB VRAM shape requirement. Use full shape and texture only when the machine meets the approximately 29 GB requirement. On a compatible machine, run one image-to-mesh smoke test and save its output. On a CPU-only machine, record the source checkout and defer the weights and inference runtime.

7. PIXELARTISTRY COMFYUI IMAGE-TO-STL WORKFLOWS

Set up pixelartistry/PixelArtistry-Image-to-3D-Print. Download and validate all five workflow JSON files and the dragon image. On a compatible Windows machine with NVIDIA CUDA and an existing ComfyUI Easy-Install plus TRELLIS.2 setup, follow the repository's official installer directions and use the 1K workflow for the first test. Configure its Blender path and use the included dragon image. Add optional Qwen or multiview model weights only if I ask for those features. On Linux or without the required GPU, stage the workflow files in the ComfyUI directory layout and report the runtime as pending.

### 5. Restore the rest of my working stack

- **Web and design.** Restore web, design and sculta lockfiles independently. Include TypeScript, Vite, Effect, ZzFX, glTF Transform, React, Drei, Fiber, Spark, Astryx CLI/core/neutral theme, Hairline, StyleX, Chromium and Puppeteer. Keep npm dependencies in their own package roots. PATH exposes CLIs, while app imports depend on the app's own dependencies. Test Spark with a small supported scene and test Three.js rendering using a real WebGL context. Record software rendering when applicable.
- **Skill recovery.** Use the full inventory at the end. Check all seven older design collections, the Sculta source and CLI, both Three.js packs, Blender pack, general engineering pack, router, image pack, GeoMeshy and demo skills. For older Astryx generated instructions, recreate the project skill using the supported CLI if missing. Inspect the 21st plugin separately from its skill files. Check availability before calling any API. Never authorize paid use. Read relevant SKILL.md and linked resources. Review external scripts before running them. Avoid duplicate skill names and broken symlinks. Show an indexed path plus an actual discovery or manual-read test for each family. An index is useful even if global installation is unavailable.
- **Browser and image path.** Install Playwright with compatible browser binaries and system dependencies, Vitest where appropriate, Pillow and FFmpeg. If the bundled WebGL binary needs Node 22 ABI 127, isolate it from Node 24 and check Xvfb/display requirements. Keep Chromium software rendering as a fallback. Report which path produced each PNG. Verify output dimensions and visible content.
- **MCP bridges.** Check Godot, Blender, Unity, both CAD servers and GeoMeshy individually. Regenerate the config after building assets. Use actual paths and supported host configuration. The earlier fingerskier environment worked with MCP 1.30.0. Verify initialization, tools/list and a harmless tool call. Blender needs its running addon socket. A Unity server handshake alone does not prove Editor access. Keep local bridges private.
- **Native builds.** Confirm the user-owned CMake prefix and executable paths in a fresh shell. Locate gltf2ozz under prefix/bin/tools if needed. Compile and link against all five libraries. Optimize a disposable GLB, convert an animated glTF with Ozz, and compile an FSL shader with a compatible backend. Verify Material Maker and Effekseer dependencies and explicitly mark GUI checks pending without a display. Use a separate compatible Voxel editor.
- **Android.** For native Android support inspect matching Godot export templates, JDK, Android SDK command-line tools, platform/build tools, adb, debug keys and existing presets. Provision compatible free dependencies where authorized. Respect license prompts. Export a debug APK from a disposable sample, install and test on an available authorized device or emulator. Distinguish export, emulator and real-device results. Never use release signing keys in test fixtures.
- **Cloud graphics.** For authorized Blender rendering, check an existing Kaggle or Colab workflow only when requested. Verify the bridge, available quota and hardware without printing secrets. Never assume an old token is accessible. Do not upload project files, run remote jobs or spend credits without permission. Keep video production separate from gameplay.
- **Audio and GitHub.** Check whether Sound, image generation and GitHub connectors are available to this task. They may require separate host configuration. Verify repository access read-only. Use original audio and authorized assets. Test FFmpeg encoding, playback after user interaction, mute and saved preferences.

### 6. Save this as the environment Start skill

> Locate GameForge Studio and the target game as separate checkouts. Source the toolkit's scripts/activate.sh in shells needing it. Run scripts/doctor.sh and check relevant dependencies. Read toolkit AGENTS.md, .agents/skills/game-development/SKILL.md and its references/tool-routing.md for game tasks. Load game-assets and game-quality when relevant. Search the generated skills-index.tsv for specialist workflows and open the actual skill files. Follow the selected game's own AGENTS.md, README, design brief, progress.md and lockfiles. Preserve working features. Choose tools based on the current request, explain significant choices briefly and carry out the work. Never install every profile at each startup. If discovery fails across repositories, load the toolkit instructions by absolute path. For a new project with no game checkout, keep its files separate from the toolkit. Never mix private project data into the toolkit.

Where supported, save this text in the environment's actual Start skill field. Verify it in a fresh task. A START.md file alone cannot demonstrate automatic execution. If cross-project discovery is unavailable, use a short project-level pointer to the toolkit where authorized. Do not overwrite existing project instructions.

### 7. Prove the setup works

Record one row per tool with source, revision, installed version, path, launch command, actual test, result, evidence location and exact outstanding dependency. Use **verified**, **installed but untested**, **source only**, **blocked** or **deferred by request**. Separate historical results from this run. Record changes made to existing configuration. Keep secrets out of the report.

Before publication, test a trivial 2D input loop, a WebGL scene, and a native Godot scene in disposable directories. Test a second shell from outside the toolkit. Check that a browser puzzle request selects lightweight tools, an Android request checks Godot export readiness and a character request finds Sculta/Blender. Verify no private game files enter the reusable snapshot. Prepare the environment for private publication. If the host requires an owner action, state exactly what remains. After publication repeat those checks in a new task. Never claim automatic persistence without this test.

## Mode B · Start or resume any game

**Short everyday request** — “Use GameForge Studio. Continue [project/repository]. My goal is [feature or idea]. Target [platform]. Preserve approved behavior, choose suitable tools, build and playtest the result. Tell me what changed and what remains unverified.”

Act as my lead gameplay engineer, designer, technical artist and tester. Use English, make routine technical decisions independently, and explain important trade-offs in beginner-friendly terms. If the task is setup or concept review only, stop at that scope. For implementation requests, deliver a playable result.

1. **Recover context.** Check branch, status, commits, existing builds, design and test fixtures. Read Genesis-game-design.md, CODEX_SETUP.md, progress.md and project-specific instructions where available. Preserve uncommitted work. Keep a baseline screenshot and a reproducible test before a major change.
2. **Find the core idea.** Identify the action, prediction, uncertainty, visible consequence, win condition and reason to replay. For new concepts, research precedents when requested, compare original mechanics, prototype the strongest idea, and show an environment concept first when requested. Translate science into intuitive play. Avoid copying existing games or artwork.
3. **Choose the smallest suitable stack.** Keep an existing engine. Use Canvas/TypeScript or Godot 2D for simple 2D play, Three.js/Vite for interactive web 3D, React Fiber/Drei where React helps, Godot for native scenes and Android. Use Unity only with a compatible project and editor. Use Effect for complex services and asynchronous failure handling. Keep basic rules pure. For multiplayer validate authoritative state, reconnection and latency.
4. **Build one complete loop.** Implement input, simulation, feedback, success, failure, retry, progression and save recovery. Use reproducible seeds for stochastic events. Keep rendering independent of game outcomes. For puzzles automatically search legal solutions within the actual constraints. Use optional hints and easier recovery levels after repeated difficulty. Never secretly force an unwinnable level.
5. **Choose art tools by job.** Sculta or GeoMeshy for original modular assets, Blender for organic surfaces, rigs, UVs, animation and baking, CAD for precise mechanics. Use Material Maker and FastNoise for surfaces, terrain tools for large worlds, voxel tools for editable terrain, Jolt for dynamic bodies, Recast for navigation, Ozz for specialized animation, Spark for splats and The Forge only for custom rendering. Preserve editable sources and compare optimized exports.
6. **Polish the moment of play.** Prioritize readable silhouettes, purposeful composition, clean controls, forgiving touch targets, responsive feedback and accessible settings. Use original sound, subtle haptics and meaningful effects. Use engine particles or Effekseer where supported. Test camera motion, reduced motion and input cancellation.
7. **Test from the player's perspective.** Run unit tests, build, load actual scenes, exercise success and failure, inspect screenshots and motion, verify saves and fallback behavior. Test desktop and mobile sizes and target devices where available. Measure performance before optimization. Check licenses before distribution.
8. **Deliver the requested change.** Update existing progress notes with evidence when the project uses them. Keep source, assets and builds together in the game workspace. Explain how to play, the checks run, assumptions and blockers. No unsolicited ZIPs, project rewrites, remote publishing, paid services or unrelated documentation.
