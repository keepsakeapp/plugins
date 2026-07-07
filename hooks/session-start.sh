#!/bin/sh
# SessionStart hook: in a Keepsake-managed project, load the skill into
# context and report snapshot status. The grep guard is load-bearing:
# `keepsake status` starts tracking whatever folder it runs in, so it must
# never run in a project that isn't already using Keepsake.
root="${1:-$CLAUDE_PLUGIN_ROOT}"
grep -qs '^\[keepsake\]' .git/config || exit 0

# The skill body, without its YAML frontmatter
awk '/^---$/ { if (c < 2) { c++; next } } c == 2' "$root/skills/keepsake/SKILL.md"

ks='/Applications/Keepsake.app/Contents/Resources/bin/keepsake'
command -v keepsake >/dev/null 2>&1 && ks=keepsake
echo
"$ks" status 2>&1 || true
