# Cloud start skill instructions
This file is the text/reference for the Cloud environment Start skill, not an automatically registered global instruction.
1. Set GAMEFORGE_HOME to the toolkit repository's absolute checkout path if not already set. Run "$GAMEFORGE_HOME/scripts/doctor.sh".
2. Source "$GAMEFORGE_HOME/scripts/activate.sh" for shell commands. Load its AGENTS.md and the game-development skill for game tasks, then only the relevant game-assets/game-quality skill.
3. Inspect the selected game repository and use its instructions. Never modify this infrastructure for routine game work. Keep the game's dependency versions separate.
4. If a necessary profile is missing, run "$GAMEFORGE_HOME/scripts/setup.sh" with the relevant profile. Report blocked features, not pretend they work.
5. Keep project code and secrets separate. Use actual build/tests and a playable UI.
