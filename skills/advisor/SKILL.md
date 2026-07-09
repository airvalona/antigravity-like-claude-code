---
name: advisor
description: Takes a step back and critiques the current plan or approach from a skeptical outside perspective before continuing, to catch flawed assumptions early. Use when the user says "/advisor", "play devil's advocate", "sanity check this approach", or before committing to a large or risky change.
---

# /advisor — Second-Opinion Pass

Port of Claude Code's `/advisor`. Important limitation: Claude Code's native
`/advisor` actually routes the question to a second model for a genuinely
independent perspective. A skill running in the same agent/session can't do
that — it can only simulate a critical second pass within the same context.
Be upfront about that difference; frame the output as "a skeptical re-read,"
not "an independent second opinion."

## Arguments
- `/advisor` — critique the current plan/approach before proceeding
- `/advisor <specific decision>` — critique one specific choice rather than the
  whole plan

## Steps

1. **Restate the current plan or decision** as it actually stands, not an
   idealized version of it.

2. **Actively look for problems**, from a skeptical stance rather than a
   supportive one:
   - What assumption is this plan resting on that hasn't been verified?
   - What's the failure mode if that assumption is wrong?
   - Is there a simpler approach that was skipped over?
   - What would this look like in 6 months — is it something that'll need
     rework soon?

3. **Weigh, don't just list.** Not every concern raised is equally important —
   say which ones are blocking versus worth noting versus minor.

4. **Give a clear recommendation**: proceed as-is, proceed with adjustments
   (name them), or stop and reconsider — don't just present pros/cons and
   leave it unresolved.

## Notes
The value of this skill is in genuinely arguing against the current approach,
not in politely rubber-stamping it. If the plan really is solid, say so plainly
after actually trying to find holes — don't manufacture concerns to seem
thorough.
