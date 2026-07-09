---
name: recap
description: Gives a one-line (or a few line) summary of what's been accomplished in the current session so far. Use when the user says "/recap", "what have we done so far", or "give me a quick summary of this session".
---

# /recap — Quick Session Summary

Port of Claude Code's `/recap`. Lighter than `compact` — this is just a status
check, not a context-compression tool, and doesn't produce a file or suggest
clearing anything.

## Behavior
Review the session so far and respond with 1-4 lines covering:
- What was accomplished (files changed, features added, bugs fixed)
- What's currently in progress, if anything
- What's next, if there's an obvious next step

Keep it tight — this is meant to be glanceable, not a full report. If the user
wants more detail or wants to free up context, point them to `compact` instead.
