---
name: compact
description: Produces a condensed summary of the current session's key decisions, changes made, and open threads, so the user can clear the conversation and continue with minimal context loss. Use when the user says "/compact", "the context is getting long", or "summarize this session before we continue".
---

# /compact — Context Compression

Port of Claude Code's `/compact`. Important limitation: a skill cannot truncate
the agent's own context window the way Claude Code's native `/compact` does —
that requires harness-level support. This skill instead produces the *summary*
half of the workflow; the user (or a follow-up instruction) still needs to run
Antigravity's native `/clear` afterward to actually free the context.

## Arguments
- `/compact` — summarize the whole session so far
- `/compact <instructions>` — summarize with a specific focus (e.g.
  "/compact focus on the auth refactor" to keep more detail on one thread and
  compress the rest harder)

## Steps

1. Review the conversation so far and extract:
   - **Decisions made** — architectural choices, library picks, naming conventions
     settled on, anything the user explicitly approved or rejected
   - **Changes made** — files created/edited and what changed in each, at a
     summary level (not a full diff)
   - **Open threads** — anything started but not finished, known bugs not yet
     fixed, questions still waiting on the user

2. Write this as a compact block, e.g.:

```
## Session summary
**Decisions:** <bullet list>
**Changes so far:** <bullet list, file: what changed>
**Open threads:** <bullet list>
**Next step:** <one line>
```

3. Tell the user: "Run `/clear` now to free context, then paste this back in
   (or say 'continue from the summary') to resume with a clean window."

4. If they want it saved for later instead of resuming immediately, offer to
   write it to a scratch file (e.g. `.agent/session-notes/<date>.md`) rather
   than just printing it.

## Notes
Don't try to preserve everything — the whole point is compression. Err toward
cutting resolved/settled details and keeping only what's still relevant to
finishing the current task.
