---
name: verify
description: Checks that a completed implementation actually satisfies the original request or spec — running tests, checking edge cases, and confirming nothing was missed — before declaring a task done. Use when the user says "/verify", "double check this works", or before marking a task complete.
---

# /verify — Implementation Verification

Port of Claude Code's bundled `verify` skill. Meant to be run as a final check
before calling a task finished, distinct from `debug` (which is for chasing
down a known problem) and `code-review` (which is a style/quality pass).

## Steps

1. **Restate the original ask** in one line to confirm scope — what was actually
   requested, not what got built (these can drift).

2. **Run the real checks:**
   - Run the project's test suite if one exists and is relevant to the change
   - Run the actual command/flow the user described, if it's something that can
     be exercised directly (start the server and hit the endpoint, run the CLI
     command, render the component, etc.) — don't just read the code and assume
     it works
   - Check edge cases implied by the request (empty input, error paths, boundary
     values) even if not explicitly listed

3. **Compare against the original ask** point by point. If the request had
   multiple parts, verify each one was actually addressed — partial completion
   presented as done is worse than flagging what's left.

4. **Report status honestly:**
   - If everything checks out: say so plainly, list what was verified
   - If something's missing or broken: say exactly what, don't soften it or bury
     it under what did work

## Notes
This skill exists to catch the gap between "the code looks right" and "the code
was actually confirmed to work." Prefer running something over reasoning about
whether it would probably work.
