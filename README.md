# Keepsake plugins

AI-tool integrations for [Keepsake](https://keepsake.gitbutler.com). They teach
your AI assistant to save and restore snapshots of your project. All of them
drive the CLI bundled inside the desktop app — install that first.

## Claude Code

```
claude plugin marketplace add keepsakeapp/plugins
claude plugin install keepsake@keepsake
```

The plugin has two parts:

- `keepsake/skills/keepsake/SKILL.md` — the skill; loads whenever the
  conversation touches snapshots, saving progress, or restoring a version.
- `keepsake/hooks/hooks.json` — a SessionStart hook that detects a
  Keepsake-managed project (a `[keepsake]` section in `.git/config`) and runs
  `keepsake status`, so the assistant knows about unsaved changes without the
  user mentioning Keepsake. The grep guard matters: `keepsake status`
  initializes any directory it runs in, so it must only run in projects that
  are already managed.

## Codex

Codex supports the same skill format, so it uses the same skill folder:

```
mkdir -p ~/.agents/skills
cp -R keepsake/skills/keepsake ~/.agents/skills/keepsake
```

(Or ask Codex's `$skill-installer` to fetch `keepsake/skills/keepsake` from
this repo.)

Codex has no session-start hooks, so there is no equivalent of the automatic
`keepsake status` on launch — detection lives in the skill itself, which
checks for the `[keepsake]` marker in `.git/config` before acting.

## Local development

```
claude plugin marketplace add /path/to/plugins
claude plugin install keepsake@keepsake
```

Keep these plugins thin: prose plus the detection hook, nothing
version-coupled. The CLI's own output is the contract, and the CLI updates
with the desktop app on a different channel than this repo.
