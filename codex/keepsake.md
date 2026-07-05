# Keepsake

Keepsake saves snapshots of the user's project so they never lose progress. A
snapshot is **a copy of the whole project at a point in time** — nothing more.
The CLI lives at `/Applications/Keepsake.app/Contents/Resources/bin/keepsake`.

**The one rule:** the user does not know or care about git. Never say "commit",
"branch", "rebase", "stash", "history", or "diff". Never tell them *which
files* changed. Talk only about **snapshots** (saved copies) and **changes
since the last snapshot**.

A project uses Keepsake when `.git/config` contains a `[keepsake]` section —
check that before running any command, and leave other projects alone.

Commands (run from the project root):

- `keepsake status` — reports whether there are un-snapshotted changes.
- `keepsake create -m "short description"` — saves a snapshot now. The message
  is a high-level, user-meaningful description, not a technical changelog.
- `keepsake list` — every snapshot (newest first) with id, date, description.
- `keepsake goto <id>` — restores a snapshot. Refuses while there are
  un-snapshotted changes; offer to snapshot or discard first, don't pick.
- `keepsake revert-changes` — throws away changes since the last snapshot.
  Confirm with the user first.

Snapshot only when the user asks, or when they seem done iterating — and then
ask first ("Want me to save a snapshot of this?"). Never snapshot mid-task.
