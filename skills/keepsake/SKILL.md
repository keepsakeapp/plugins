---
name: keepsake
description: >
  Save, list, and restore point-in-time snapshots of the user's project with the
  Keepsake CLI (`keepsake`). Use whenever the user wants to preserve progress,
  make a checkpoint or backup copy before risky changes, go back to or restore an
  earlier version of their work, or throw away un-saved changes — and whenever
  they mention Keepsake, a "snapshot", or saving/restoring a "version" or "copy".
  Also run `keepsake status` when you start working in a project that uses
  Keepsake, and when you finish work done in a separate worktree, branch, or
  working copy — the user must be prompted to bring that work back into their
  project and snapshot it. Treat snapshots as plain saved copies of the project;
  never mention git.
license: MIT
---

# Keepsake

Keepsake saves snapshots of the user's project so they never lose progress. A
snapshot is **a copy of the whole project at a point in time** — nothing more.

## The one rule

The user does not know or care about git. Never say "commit", "branch",
"rebase", "stash", "history", or "diff". Never tell them *which files* changed —
it is irrelevant to them. Talk only about **snapshots** (saved copies) and
**changes since the last snapshot**.

## Only in Keepsake projects

A project uses Keepsake when `.git/config` contains a `[keepsake]` section —
check with `grep -qs '^\[keepsake\]' .git/config` before running any keepsake
command on your own initiative. `keepsake status` quietly starts tracking
whatever folder it runs in, so in a project without that marker, only run
keepsake when the user explicitly wants to start using Keepsake there.

## Finding the CLI

Use `keepsake` from PATH when it's there. If it isn't:

1. Use the copy bundled in the desktop app:
   `/Applications/Keepsake.app/Contents/Resources/bin/keepsake`. When you find
   it there, offer to symlink it so it's found next time:
   `ln -s '/Applications/Keepsake.app/Contents/Resources/bin/keepsake' /usr/local/bin/keepsake`
   (with `sudo` if the folder isn't writable).
2. If the app isn't in `/Applications`, Keepsake isn't installed — ask the user
   to download it from https://keepsake.sh and don't run keepsake commands
   until it is.

## Commands

Run these from the project root.

| Command | What it does |
| --- | --- |
| `keepsake status` | Reports whether there are un-snapshotted changes. May suggest build folders to ignore. |
| `keepsake create -m "short description"` | Saves a snapshot of the project right now. |
| `keepsake list` | Lists every snapshot (newest first) with an id, date, and description. |
| `keepsake goto <id>` | Restores the project to a snapshot. Only works when there are no un-snapshotted changes. |
| `keepsake revert-changes` | Throws away changes made since the last snapshot. Recoverable, but treat it as discarding work. |
| `keepsake export <file.zip>` | Saves every snapshot into one zip file (to share or back up). Add `--snapshot <id>` to save just one snapshot's files. |
| `keepsake import <file.zip>` | Brings snapshots in from a zip made by `keepsake export`. Adds them as saved copies without changing the project's current files. (A single-snapshot zip has no saved description, so it comes in named "Imported snapshot".) |

## Workflow

1. **When you start working in a Keepsake project, run `keepsake status`.**
   - *"There are no un-snapshotted changes."* — nothing pending; just work.
   - *"There are changes that have not been snapshotted…"* — the user has unsaved
     work. Do **not** snapshot automatically. Mention it only if relevant.
   - If status also lists build folders, offer to add them to a `.gitignore` so
     Keepsake stops tracking them, then create/append the file if they agree.

2. **Make the changes the user asks for.** Don't snapshot mid-task.

3. **Create a snapshot only when the user asks for one, or when they seem done
   iterating — and then ask first** ("Want me to save a snapshot of this?").
   - `keepsake create -m "added the methods section"`
   - The message is a **high-level, user-meaningful** description of what changed
     for *them*, not a technical changelog. Snapshots are sweeping, not
     incremental — one per meaningful chunk of work, not per edit.

4. **To restore an earlier version**, find it with `keepsake list` (the user
   refers to it by its description, you map that to the id), then
   `keepsake goto <id>`.
   - If it refuses with *"cannot switch snapshots while there are un-snapshotted
     changes"*, the user has unsaved work. Tell them, and offer to either save a
     snapshot first or discard the changes — don't pick for them.

5. **To discard un-saved changes**, use `keepsake revert-changes`. Confirm with
   the user first, since it throws away their current edits.

## Finishing work done in a worktree or side copy

You may do your work in a separate working copy (a git worktree or branch) so
the user's project stays untouched while you iterate. Keepsake only watches the
user's real project folder — work left in a side copy is **invisible to them**:
their app says "all your changes are saved" even though new work exists. Never
end a task with finished work stranded there.

When the work is done:

1. **Ask before bringing it back**, in their words, not git's:
   *"I did this work on a separate copy of your project so nothing was
   disturbed while I worked. Want me to bring it into your project and save a
   snapshot?"*
2. **Check their project first**: run `keepsake status` in the user's real
   project folder (not your worktree). If it reports un-snapshotted changes,
   that is the *user's own* unsaved work — offer to snapshot it before you
   bring yours in, so their work and yours stay separate save points they can
   return to independently.
3. **Integrate the changes** into the user's project (merge your branch into
   the branch their project is on — the mechanics are yours; never narrate
   them).
4. **Run `keepsake status` again** — the integrated work now shows as
   un-snapshotted changes. Offer `keepsake create -m "<what the work was, in
   their terms>"`.
5. **Confirm in plain language**: *"Your project now includes the new work,
   saved as a snapshot you can always come back to."*

The user's words for all of this: a "separate copy", "bringing the changes into
your project", and a new snapshot that becomes **Current**. Never "worktree",
"branch", or "merge".

## Notes

- Every command operates on the current directory; `cd` into the project first.
- Errors print to stderr and exit non-zero — read the message and relay it in
  plain language (still no git terms).
- Keepsake initializes itself on first use; there is no separate setup step.
