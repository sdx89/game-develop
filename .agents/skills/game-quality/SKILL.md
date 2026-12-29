---
name: game-quality
description: Test, debug, optimize and validate playable games, levels, input, physics, animation, save states, browser rendering, accessibility, mobile builds and release readiness.
---
# Game quality
- Establish acceptance criteria for the requested mechanic before edits. Unit test rule engine, state transitions, invalid inputs and save/restore.
- For puzzles, enumerate or search legal solutions, include all marked random outcomes, and regression-test generated levels against move/time limits. For procedural content use seeded replay tests. Ensure visual events match the actual result.
- Run existing lint/build/test commands, launch a playable build, and exercise at least one complete level or core loop. Check actual screenshots for framing, overlapping UI, readable labels, feedback, hit areas and mobile viewport. Test failure/retry and pause/resume.
- Profile asset sizes, load time, draw calls and performance on available devices; compare before and after. Use headless renderer as a smoke test, not a substitute for target-device performance.
- On Godot, verify headless imports and engine errors, then export/test Android only if SDK, templates and target environment are present. Never imply an APK/device test that has not happened.
- Preserve unrelated source and existing working behavior. Disclose checks actually run, skipped, and blockers. Fix defects before declaring the requested feature complete.
