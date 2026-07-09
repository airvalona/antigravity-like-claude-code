# antigravity-claude-parity

Brings Claude Code's missing `/` commands to Antigravity CLI (`agy`) as native
skills, so you get Claude Code's workflow on top of Antigravity's agent harness.

## Why this exists

Antigravity CLI already has native equivalents for a lot of Claude Code's
surface — `/clear`, `/resume`, `/rewind`, `/fork`, `/plan`, `/btw`, `/mcp`,
`/agents`, `/hooks`, `/permissions`, `/config`, `/model`, `/skills`, `/diff`,
and more. This package intentionally does **not** re-wrap any of those — that
would just create conflicting, redundant commands.

Instead, it only fills the actual gaps: the handful of Claude Code commands
that don't have a native Antigravity equivalent yet.

## What's included

| Command | What it does |
|---|---|
| `/init` | Scans the project and generates an `AGENTS.md` project-memory file |
| `/memory` | View, append to, or edit `AGENTS.md` without hand-editing it |
| `/code-review` | Full bug/security/performance/test-coverage review of a diff |
| `/simplify` | Cleanup-only pass — no bug hunting, just reduces complexity |
| `/security-review` | Focused vulnerability scan (injection, secrets, auth, config) |
| `/review` | Fast, single-pass sanity check on a PR or diff |
| `/compact` | Summarizes the session so you can `/clear` with minimal context loss |
| `/usage-report` | Best-effort session activity summary (files touched, calls made) |
| `/team-onboarding` | Generates an `ONBOARDING.md` ramp-up doc for new teammates |
| `/doctor` | Diagnoses project-level setup issues (missing deps, broken scripts) |
| `/debug` | Structured reproduce → isolate → verify → fix debugging workflow |
| `/recap` | Quick "what have we done so far" summary |
| `/export` | Exports session decisions/changes to a markdown file |
| `/verify` | Confirms a completed task actually satisfies the original ask |
| `/deep-research` | Multi-angle, multi-search research workflow for broad questions |
| `/advisor` | Skeptical second-pass critique of the current plan (see note below) |
| `/skill-creator` | Scaffolds new skills into this package from a plain-language description |

**Note on `/advisor` and `/compact`:** these two can't be 100% faithful ports.
Claude Code's `/advisor` calls a genuinely separate model; a skill running in
the same session can only simulate a critical second pass. Claude Code's
`/compact` truncates the harness's context directly; a skill can't do that —
it produces the summary, then tells you to run Antigravity's native `/clear`
yourself. Both skills say this explicitly rather than pretending otherwise.

`/usage-report` is similarly best-effort — it can't see real token/billing
data the way Claude Code's `/cost` can, so it reports activity instead and
says so.

## Install

```bash
git clone https://github.com/<your-username>/antigravity-claude-parity.git
cd antigravity-claude-parity
./install.sh
```

This copies each `skills/<name>/` folder into
`~/.gemini/antigravity-cli/skills/` (global scope — available in every
project). Restart Antigravity CLI, then run `/skills` to confirm they loaded.

## Uninstall

```bash
./uninstall.sh
```

## Updating

Re-running `install.sh` will **not** overwrite existing installed skills. To
pick up changes, remove the ones you want to update first (or just run
`uninstall.sh` then `install.sh`).

## Adding your own skills to this package

Each skill is just a folder with a `SKILL.md`:

```
skills/
└── my-skill/
    ├── SKILL.md      # required — frontmatter (name, description) + instructions
    ├── scripts/      # optional helper scripts
    └── resources/    # optional templates/assets
```

The `description` field is what the agent uses to decide when to activate the
skill — write it in third person with concrete trigger phrases, the way the
existing skills in this repo do.

## Structure

```
antigravity-claude-parity/
├── README.md
├── install.sh
├── uninstall.sh
└── skills/
    ├── init/SKILL.md
    ├── memory/SKILL.md
    ├── code-review/SKILL.md
    ├── simplify/SKILL.md
    ├── security-review/SKILL.md
    ├── review/SKILL.md
    ├── compact/SKILL.md
    ├── usage-report/SKILL.md
    ├── team-onboarding/SKILL.md
    ├── doctor/SKILL.md
    ├── debug/SKILL.md
    ├── recap/SKILL.md
    ├── export/SKILL.md
    ├── verify/SKILL.md
    ├── deep-research/SKILL.md
    ├── advisor/SKILL.md
    └── skill-creator/SKILL.md
```
