---
name: review
description: Gives a fast, single-pass review of a pull request or the current changes — lighter weight than /code-review, meant for a quick sanity check rather than a deep audit. Use when the user says "/review", "quick review", or "sanity check this PR".
---

# /review — Fast PR Review

Port of Claude Code's `/review`. This is the "quick pass" version — for a deep
multi-angle audit use `code-review` instead.

## Arguments
- `/review` — quick pass on the current uncommitted diff
- `/review <PR number or branch>` — quick pass on that PR/branch's diff against
  its base

## Steps
1. Pull the diff (`git diff` or `git diff <base>...<branch>`, or `gh pr diff <n>`
   if the GitHub CLI is available and a PR number was given).
2. Single pass, no sub-checklists: read the diff top to bottom and flag anything
   that would make you hesitate to approve — bugs, missing error handling,
   unclear intent, obviously missing tests.
3. Keep the output short: a 2-4 sentence overall take, followed by a short list
   of specific concerns (if any), each one line.
4. Do not apply fixes — this command reports only.

## When to escalate
If the diff is large, touches security-sensitive code, or the quick pass surfaces
something serious, say so explicitly and suggest the user run `code-review` or
`security-review` for a deeper look rather than trying to cover everything here.
