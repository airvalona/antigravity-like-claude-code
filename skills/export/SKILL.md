---
name: export
description: Exports the current session's key content (decisions, code changes, explanations) to a markdown file the user can keep or share. Use when the user says "/export", "save this conversation", or "write this session out to a file".
---

# /export — Session Export

Port of Claude Code's `/export`.

## Arguments
- `/export` — export to a default-named file (e.g.
  `.agent/session-notes/session-<date>-<time>.md`)
- `/export <filename>` — export to that specific path

## Steps

1. Compile the session into a readable markdown document:
   - A short title/summary line at the top
   - Chronological sections for major pieces of work, each with what was asked
     and what was done (paraphrase the conversation, don't just dump raw turns)
   - Any code changes, referenced by file path with a short description of the
     change rather than pasting full diffs unless the user wants that level of
     detail
   - Open questions or follow-ups left at the end

2. Write it to the target path. Create the `.agent/session-notes/` directory if
   it doesn't exist and no explicit path was given.

3. Confirm the file path back to the user.

## Notes
This is for the user's own record-keeping (or to hand off to a teammate) — write
it as a standalone document that makes sense without the original conversation
attached.
