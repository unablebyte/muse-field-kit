# Parallel review panel for big calls

> 中文：大决定先让几个小弟从不同角度挑刺，再汇总拍板。
> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

Use this before a consequential or hard-to-reverse decision: publishing,
deleting, migrating, spending, choosing an architecture, or trusting a
surprising claim. Skip it for routine work.

## Steps

- Write the decision in one sentence, plus what would make it wrong.
- Assign reviewers different angles, not the same prompt three times:
  one hunts factual errors, one hunts downside and irreversibility, one
  argues the strongest alternative. Use sub-models or subagents in
  parallel so they cannot anchor on each other.
- Give each reviewer the same source material and the same question:
  verdict, top risks, and the one check that would settle it.
- Collect verdicts, then rank findings by severity and evidence, not by
  how many reviewers said them. A single reviewer with proof beats three
  with vibes.
- Run the settling check yourself when one exists. Then decide, and tell
  the user the verdict, the strongest objection, and how it was handled.

## Limits

- Reviewers share blind spots with the main model. The panel catches
  slips and one-sided framing, not unknown unknowns.
- Keep the panel small. Three angles cover most calls; more reviewers
  mostly add cost and repetition.
