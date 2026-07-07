# Keepsake plugins

AI-tool integrations for [Keepsake](https://keepsake.gitbutler.com). They teach
your AI assistant to save and restore snapshots of your project. All of them
drive the CLI bundled inside the desktop app — install that first.

## One authoritative file

[`skills/keepsake/SKILL.md`](skills/keepsake/SKILL.md) is the only file you
edit. Everything else that carries the skill's prose — `AGENTS.md`, the Cursor
rule, the Windsurf rule, the Copilot instructions — is generated from it:

```
mise run sync    # regenerate every provider copy
mise run check   # fail if a copy has drifted (for CI)
```

Edit the skill, run `sync`, commit the lot.

## Claude Code

```
claude plugin marketplace add keepsakeapp/plugins
claude plugin install keepsake@keepsake
```

Two parts:

- `skills/keepsake/SKILL.md` — the skill; loads whenever the conversation
  touches snapshots, saving progress, or restoring a version.
- `hooks/hooks.json` → `hooks/session-start.sh` — a SessionStart hook that
  detects a Keepsake-managed project (a `[keepsake]` section in `.git/config`),
  loads the whole skill into context, and runs `keepsake status` — so the
  assistant snapshots proactively without the user ever mentioning Keepsake.
  The grep guard matters: `keepsake status` initializes any directory it runs
  in, so it must only run in projects that are already managed.

## Codex

```
codex plugin marketplace add keepsakeapp/plugins
```

Uses the same skill and the same session-start hook (`.codex-plugin/plugin.json`
points at them). Without the plugin, the skill folder alone also works:
`cp -R skills/keepsake ~/.agents/skills/keepsake`.

## GitHub Copilot CLI

```
copilot plugin marketplace add keepsakeapp/plugins
copilot plugin install keepsake@keepsake
```

Same skill and hook via `.github/plugin/` and `hooks/copilot-hooks.json`. For
Copilot in the IDE, copy the generated `.github/copilot-instructions.md` into
your project instead.

## Gemini CLI

```
gemini extensions install https://github.com/keepsakeapp/plugins
```

Loads the generated `AGENTS.md` as always-on context (see
`gemini-extension.json`).

## Cursor

Copy the generated rule into your project:

```
mkdir -p .cursor/rules
curl -fsSL https://raw.githubusercontent.com/keepsakeapp/plugins/main/.cursor/rules/keepsake.mdc -o .cursor/rules/keepsake.mdc
```

## Windsurf

```
mkdir -p .windsurf/rules
curl -fsSL https://raw.githubusercontent.com/keepsakeapp/plugins/main/.windsurf/rules/keepsake.md -o .windsurf/rules/keepsake.md
```

## Local development

```
claude plugin marketplace add /path/to/plugins
claude plugin install keepsake@keepsake
```

Keep these plugins thin: prose plus the detection hook, nothing
version-coupled. The CLI's own output is the contract, and the CLI updates
with the desktop app on a different channel than this repo.
