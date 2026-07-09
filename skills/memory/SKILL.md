---
name: memory
description: Opens, edits, or appends to the project's AGENTS.md memory file, or records a quick standing instruction. Use when the user says "/memory", "remember that...", "add to project memory", or "always do X in this project".
---

# /memory — Project Memory Editor

Port of Claude Code's `/memory`. Lets the user manage persistent project context
without hand-editing files.

## When to run
- User says `/memory` with no arguments → show the current `AGENTS.md` contents.
- User says `/memory <instruction>` or "remember that ..." → append it.
- User says "forget that ..." or "remove ... from memory" → find and remove the
  matching line(s).

## Behavior

1. **No `AGENTS.md` yet?** Suggest running the `init` skill first, unless the request
   is a single quick note — in that case create a minimal `AGENTS.md` with just a
   `## Notes` section and the new entry.

2. **Appending:** Add new entries under a `## Notes` heading (create it if missing).
   Keep each entry to one concise line. Do not duplicate an existing equivalent entry —
   check first and merge/replace if one already covers the same ground.

3. **Removing:** Locate the line(s) that match the user's description and delete them.
   Confirm what was removed.

4. **Viewing:** Print the full current `AGENTS.md` back to the user, not a summary.

5. **Scope:** This skill only touches the workspace-level `AGENTS.md`. If the user
   wants something remembered across *all* projects, tell them to say so explicitly
   and write to the global memory file instead (check Antigravity's configured
   global memory path before assuming one).

## Notes
Unlike Claude Code's `/memory`, this does not open an interactive editor UI —
it makes the edit directly and shows the result, since Antigravity CLI is
prompt-driven rather than keybinding-driven for this action.
