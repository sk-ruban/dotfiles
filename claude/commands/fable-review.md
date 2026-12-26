---
description: Have a Fable subagent review the changes for bugs. Use only when I ask for a Fable review.
argument-hint: "[PR, path or focus]"
---

Get one Fable subagent on high effort to review: $ARGUMENTS
If nothing is given, review everything changed in this session, including uncommitted work and open PRs.

Tell it the goal of the change and where the diff is, but not your own opinion of the code. Ask it to look for:
- Bugs, regressions and missed edge cases
- Leaked secrets or personal data
- Dead, duplicated or unnecessary code

It should only report, not edit, and give a file, line and concrete failure for each finding.

Check each finding against the code yourself, since some will be wrong. Then:
- Fix the clear bugs and rerun the tests.
- Ask me before any fix that changes intended behaviour.
- Tell me briefly what you fixed, what you rejected and why, and what needs my call.
