# Project agent instructions

These instructions apply only to this repository.

## Authorization and scope

Modify files or run commands that write to disk only as needed to fulfill a
concrete implementation request or a specific plan the user clearly approves.
Skip unrelated refactoring and cleanup.

Analysis, review, explanation, and planning alone are read-only, including
caches, temporary files, and generated output. Return the requested findings
or plan.

Before acting outside the authorized scope, ask for approval and describe the
action, why it is needed, and its expected impact. Continue independent work
within scope.

## Git commits

Use the [git-commit skill](.agents/skills/git-commit/SKILL.md) whenever creating Git commits.


## Official Flutter and Dart skills

Official skills are installed in `.agents/skills/` from `flutter/agent-plugins`
and `dart-lang/skills`, following https://docs.flutter.dev/ai/get-started.
Use the relevant skill's `SKILL.md` when a task matches its description.
Installation sources and content hashes are recorded in `skills-lock.json`.

## Official Flutter rules

Read and follow `.agent/rules/flutter-hot-reload.md` when modifying Dart files
under `lib/`. This is the upstream Flutter hot reload rule, preserved verbatim.

## Dart and Flutter MCP server

Project configuration is in `.pi/mcp.json` for Pi and `.vscode/mcp.json` for
VS Code. `.pi/settings.json` explicitly enables Pi's built-in MCP extension
for this project, overriding any user-level disable setting.
Both clients run the official SDK-bundled `dart mcp-server` using the Dart SDK
on PATH. Start the assistant with this project's Flutter SDK on PATH.

To reload this setup in Pi, run `/reload`, then inspect `/mcp`.

To update the project-local skills, run from the repository root:

```sh
npx --yes skills add flutter/agent-plugins --skill '*' --agent universal --yes
npx --yes skills add dart-lang/skills --skill '*' --agent universal --yes
```

Rule source: https://github.com/flutter/agent-plugins/blob/main/rules/flutter-hot-reload.md
