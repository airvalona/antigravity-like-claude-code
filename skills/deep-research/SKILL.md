---
name: deep-research
description: Runs a structured multi-step research process on a topic or question, using web search across multiple angles before synthesizing a thorough answer, rather than answering from a single search. Use when the user says "/deep-research", asks for a thorough investigation, or the topic is broad enough that one search wouldn't cover it well.
---

# /deep-research — Multi-Step Research Workflow

Port of Claude Code's bundled `deep-research` skill.

## When to use
Broad or multi-part questions, comparisons, or anything where a single search
would only give a surface-level answer — not simple factual lookups.

## Steps

1. **Break the topic into sub-questions.** Before searching, list the distinct
   angles that need covering (e.g. for "should we migrate to X", that's:
   what X is, current adoption/maturity, migration cost, comparison to
   current stack, known pitfalls).

2. **Search each angle separately.** Don't combine multiple sub-questions into
   one search query — it returns shallow results for all of them. Use short,
   specific queries (2-6 words), starting broad and narrowing based on results.

3. **Follow up on gaps.** After the first pass, check which sub-questions are
   still thin and search again with reformulated queries or more specific terms.

4. **Prefer primary sources** (official docs, source repos, original
   announcements) over aggregator/blog summaries when both are available.

5. **Synthesize, don't just list.** The final answer should be organized around
   the sub-questions, not around which search produced which fact. Note where
   sources disagree rather than silently picking one.

6. **Cite sources** by name/link so the user can verify anything load-bearing.

## Notes
Scale the number of searches to the complexity of the question — a handful for
a medium comparison, more for something genuinely open-ended. Stop once every
sub-question is actually grounded in something retrieved, not just plausible.
