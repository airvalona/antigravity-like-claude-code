---
name: init
description: Scans the current project and generates or updates an AGENTS.md file containing directory structure, build/test/lint commands, coding conventions, and architecture notes. Use when the user says "/init", "initialize this project", "set up project memory", or asks the agent to learn the codebase's conventions for the first time.
---

# /init — Project Memory Initializer

Port of Claude Code's `/init` command. Antigravity CLI has no native command that
auto-generates project memory, so this skill fills that gap by producing an
`AGENTS.md` file (Antigravity's equivalent of `CLAUDE.md`).

## When to run
- The user explicitly asks to `/init`, "initialize this project", or "generate project memory".
- No `AGENTS.md` exists in the project root and the user is starting real work.

## Steps

1. **Check for an existing `AGENTS.md`** in the project root.
   - If it exists, read it first and treat this as an *update*, not an overwrite. Preserve
     any manually-added sections (look for a `<!-- manual -->` marker) verbatim.

2. **Inventory the project**
   - Detect the language(s) and framework(s) from manifest files (`package.json`,
     `pyproject.toml`, `Cargo.toml`, `go.mod`, `requirements.txt`, etc.).
   - List the top 2 levels of the directory tree, ignoring `node_modules`, `.git`,
     `dist`, `build`, `.venv`, and other generated/vendor directories.
   - Identify entry points (main files, index files, CLI entry scripts).

3. **Extract commands**
   - Find and record the exact commands for: install, build, run, test, lint, and format.
     Pull these from `package.json` scripts, `Makefile` targets, `pyproject.toml`,
     CI config files (`.github/workflows/*.yml`), or README instructions — in that
     priority order. Never guess a command; if none is found, state that explicitly
     rather than inventing one.

4. **Infer conventions**
   - Skim a handful of representative source files to note: naming conventions,
     import style, error-handling patterns, test file location/naming, and any
     linter/formatter config (`.eslintrc`, `ruff.toml`, `.prettierrc`, etc.).
   - Do not invent conventions not actually observed in the code.

5. **Write `AGENTS.md`** with this structure:

```markdown
# Project: <name>

## Overview
<1-3 sentence description inferred from README/package metadata>

## Stack
<languages, frameworks, key dependencies>

## Structure
<top-level directory map with one-line purpose per folder>

## Commands
- Install: `<command>`
- Build: `<command>`
- Test: `<command>`
- Lint: `<command>`
- Run: `<command>`

## Conventions
<observed naming, structure, and style conventions>

## Notes
<anything unusual an agent should know before editing this codebase>
```

6. **Confirm with the user** before writing if `AGENTS.md` already has substantial
   manual content — show a diff-style summary of what would change.

## Output
A single `AGENTS.md` file in the project root. Keep it under ~150 lines — this is
a map for the agent, not full documentation. Link out to existing docs rather than
duplicating them.
