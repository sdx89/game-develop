# GameForge Studio startup

During configuration replace TOOLKIT_ROOT with the absolute toolkit checkout in this environment. Save these instructions in the Cloud Start skill.

For game work, run the following from the target game's working directory. Replace the path argument if the game is in another folder.

```bash
source "TOOLKIT_ROOT/scripts/activate.sh"
bash "$GAMEFORGE_HOME/scripts/start.sh" "$PWD"
```

Read the toolkit AGENTS.md, WORKFLOW.md Mode B, and the development skill and routing reference under .agents/skills/game-development. Read game-assets for art and game-quality for build, testing and delivery. Load relevant external skills by looking up their relative paths in $GAMEFORGE_CACHE/skills-index.tsv. Check the target game's own instructions, saved work and lockfiles first. Use the project's engine. For a new game choose the simplest fit for play and target devices. Never assume sibling repositories automatically inherit these instructions.

For each missing capability, check the private setup status, provision only the affected profile and validate it. Never guess that an editor, model, token or remote service is connected. Keep all game source outside this public toolkit. Use Mode A only for environment work.
