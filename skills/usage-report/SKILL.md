---
name: usage-report
description: Gives a best-effort summary of the current session's activity (tool calls made, files touched, approximate turn count) as a stand-in for Claude Code's /cost token/usage tracking. Use when the user says "/usage-report", "/cost", "how much have we used this session", or asks about session cost.
---

# /usage-report — Session Activity Summary

Port of Claude Code's `/usage` (`/cost`). Important limitation: Antigravity CLI's
billing model and token accounting are not exposed to skills the way Claude Code's
harness exposes `/cost` — this skill cannot report exact token counts or dollar
amounts. It gives a best-effort activity summary instead, and points to the real
source of truth.

## Arguments
- `/usage-report` — summarize the current session's activity

## Steps

1. Count and list from the current session:
   - Number of assistant turns / responses so far
   - Files read, created, or edited (deduplicated list)
   - Tool/command invocations made (bash commands run, searches performed, etc.)

2. Present as a short table or bullet list, e.g.:
```
## Session activity
Turns: 14
Files touched: 6 (list)
Commands run: 9
```

3. **Do not fabricate token counts or cost figures.** If the user needs exact
   usage/billing numbers, tell them plainly that this skill can't see that data
   and point them to `agy` config/account settings or Google Cloud billing
   console, whichever applies to their setup — don't guess which.

## Notes
This is the one Claude Code command this package can only partially replicate,
since real usage accounting lives in the harness, not in prompt-level skills.
Flag that limitation to the user rather than presenting an estimate as authoritative.
