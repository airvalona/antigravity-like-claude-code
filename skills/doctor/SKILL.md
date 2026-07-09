---
name: doctor
description: Diagnoses common environment and setup issues for the current project — missing dependencies, misconfigured tooling, broken scripts referenced in AGENTS.md. Use when the user says "/doctor", "something's broken with my setup", or the agent's own commands keep failing.
---

# /doctor — Environment Diagnostics

Port of Claude Code's `/doctor`. Antigravity CLI has its own `--help`/install
diagnostics for the CLI itself, but nothing that checks *project-level* setup
health — that's the gap this fills.

## Steps

1. **Check declared commands actually work.** If `AGENTS.md` lists install/build/
   test/lint commands, dry-run each with a safe check (e.g. `--version` or
   `--help` on the underlying tool, not the full command) to confirm the tool is
   installed and on PATH.

2. **Check for common breakage:**
   - Lockfile out of sync with manifest (e.g. `package-lock.json` older than
     `package.json`, or missing entirely)
   - `.env.example` present but `.env` missing
   - Referenced scripts in `AGENTS.md` or `package.json` that point to files
     which no longer exist
   - Git repo in a broken state (detached HEAD, unresolved merge conflicts,
     large numbers of untracked files that look like build artifacts)

3. **Report findings** as a simple pass/fail checklist:
```
✔ Node.js installed (v20.11.0)
✘ package-lock.json missing — run `npm install`
✔ AGENTS.md commands resolve
✘ .env missing (.env.example present) — copy and fill in required values
```

4. Offer to fix the straightforward ones directly (e.g. running `npm install`,
   copying `.env.example` to `.env`) but ask before touching anything that
   could overwrite existing config.

## Notes
This is a project-health check, not a full system diagnostic — don't try to
audit the user's entire machine, only what's relevant to this project running
correctly.
