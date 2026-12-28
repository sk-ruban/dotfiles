---
description: Merge the PR once CI is green and Greptile gives it 5/5
argument-hint: "[PR number or URL]"
disable-model-invocation: true
---

I've reviewed the PR and approve merging it: $ARGUMENTS
If no PR is given, use the one from this conversation, or else the current branch's.

Merge it once both are true for the latest commit:
- All CI checks are green
- Greptile's confidence score is 5/5 (ignore scores from older commits)

If the repo has no CI or Greptile doesn't review it, go by the checks and reviews it does have, and tell me which were missing.
A review that just hasn't started yet doesn't count as missing.

If they're still running, watch the PR and merge when they pass. Don't wait for TREX.

If CI fails or Greptile scores below 5/5, fix it, push and wait again.
Running this command is my approval to commit and push those fixes to this PR.
Stop and check with me first if a fix would change behaviour I already reviewed.

Merge and clean up following the Git rules in my CLAUDE.md.
Then tell me what you fixed along the way, if anything.
