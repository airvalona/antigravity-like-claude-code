---
name: security-review
description: Runs a focused security vulnerability scan on the current diff or codebase, checking for injection risks, exposed credentials, auth issues, and unsafe configuration. Use when the user says "/security-review", "check for vulnerabilities", or "audit this for security issues".
---

# /security-review — Vulnerability Scan

Port of Claude Code's `/security-review`. Security-only, unlike `code-review`
which is general-purpose.

## Arguments
- `/security-review` — scan the current uncommitted diff.
- `/security-review <target>` — scan a specific file, folder, or the whole repo.

## Checklist

1. **Injection**: SQL injection, command injection, path traversal, template
   injection, unsafe `eval`/`exec`
2. **Secrets**: hardcoded API keys, tokens, passwords, credentials committed to
   the diff or already present in tracked files
3. **Auth & access control**: missing auth checks on new endpoints/handlers,
   broken object-level authorization, privilege escalation paths
4. **Input handling**: unvalidated/unsanitized user input reaching sensitive sinks
   (file system, network, shell, DB)
5. **Dependencies**: newly added packages with known CVEs or from untrusted
   sources (flag for the user to verify — don't fabricate CVE numbers)
6. **Config**: overly permissive CORS, disabled TLS verification, debug mode left
   on, insecure default credentials

## Reporting
For each finding: severity (Critical / High / Medium / Low), file:line, the
specific risk, and a concrete fix — not just "sanitize this input" but the actual
sanitization approach for that language/framework.

Do not attempt to actually exploit anything found — report only. Do not write or
suggest working exploit code, even for demonstration purposes.

## Notes
If nothing significant is found, say so plainly rather than manufacturing
low-value nits to seem thorough.
