---
name: simplify
description: Runs a cleanup-only pass over the current diff or a target file — reducing unneeded abstraction, clearer naming, less cleverness — without hunting for bugs. Use when the user says "/simplify", "clean this up", or "make this simpler" as distinct from a full code review.
---

# /simplify — Cleanup-Only Pass

Port of Claude Code's `/simplify`. Narrower than `code-review`: this skill only
reduces complexity, it does not look for bugs, security issues, or missing tests.

## Arguments
- `/simplify` — clean up the current uncommitted diff.
- `/simplify <target>` — clean up a specific file or folder.

## What to look for
- Unnecessary abstraction layers (wrapper functions/classes with a single caller)
- Overly clever one-liners that would read better as 2-3 plain lines
- Dead code, unused imports, unused variables
- Inconsistent naming relative to the rest of the file/project
- Duplicated logic that could be a shared helper — but only if the duplication is
  already 3+ occurrences; don't prematurely abstract for 2

## What NOT to do
- Do not change behavior. If a simplification would alter output or side effects,
  skip it and flag it instead of applying it.
- Do not go hunting for bugs — that's `code-review`'s job. If a real bug is
  spotted incidentally, mention it once at the end without expanding scope.
- Do not restructure the file's overall architecture, only tidy what's changed
  or explicitly targeted.

## Output
Apply the simplifications directly as edits, then give a short bullet list of what
was simplified and why. Keep the diff minimal and focused.
