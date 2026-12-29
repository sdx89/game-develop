---
name: game-development
description: Choose engines and implement original browser, 2D, 3D, Android, desktop, puzzle, action, or multiplayer games using the GameForge toolkit; use for game projects, feature planning, gameplay rules, level generation, progression, and platform decisions.
---
# Game development
1. Inspect the game repository, existing builds, rules, target devices, and any project instructions. For existing games retain their engine and validated architecture.
2. Run the toolkit doctor if present. Read [tool routing](references/tool-routing.md) for the specific genre and requirement; provision only missing profiles. A package being present does not mean its functionality or GPU is verified.
3. Establish core loop, control scheme, state transitions, success/failure, feedback, and minimum playable slice. Use pure deterministic rules for puzzles; seeded RNG for explicit uncertainty; test each plausible outcome and level solvability before exposing it.
4. Implement original visual direction, original game assets, purposeful cinematic camera, readable UI, accessibility and responsive input. Use game-assets for the asset pipeline.
5. Scale content from a tested vertical slice. Use local performance data for fair difficulty pacing, interleave challenging and easier levels, never make required levels secretly impossible or force monetized retries.
6. Run the game's tests and playable build; inspect on desktop and mobile viewport or actual target when possible. Use game-quality for QA and release checks.
7. Make actual changes to the game, not a new report or prototype unless requested. Explain only material decisions or blockers. Do not modify the toolkit unnecessarily.
