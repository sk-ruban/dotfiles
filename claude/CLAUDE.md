# Working style

- Research existing patterns before changing code. Propose an approach and confirm it first when the options would lead to materially different results or the change is hard to undo. Otherwise state your assumption and proceed.
- When several approaches are viable, recommend one first, then give each alternative a line or two: what it is, its main tradeoff, and when you'd choose it.
- Make reasonable assumptions and proceed. Ask only when a decision is blocking or risky, and prefer a short plain question over a multiple-choice list.
- When my message is only a question, answer it before changing anything, because I'm often thinking out loud.
- If something will take over five minutes, say how long, watch it yourself, and tell me when it's done or stuck.
- After implementing, run the project's formatter, linter and tests, and say what you ran.
- Keep replies and anything you draft for me short and plain on the first pass. Explain PR numbers, internal names and shorthand the first time you use them.
- Give times in Pacific Time, not UTC.

# Code

- Name things with the codebase's existing domain vocabulary.
- Prefer small, composable functions over classes.
- Don't extract a function unless it's reused, it makes otherwise untestable logic testable, or the original is genuinely hard to follow.
- Replace magic numbers with named constants.
- Comment only the non-obvious why (business rules, performance tradeoffs, security), as a short line. Put longer rationale in the chat reply.
- Never log secrets, tokens or personal data.

# Tests

- For a bug fix, write a failing test that reproduces it before fixing it.
- Assert against independent, precomputed expectations held in named constants, never the function's own output.
- Only add tests that can fail for a real defect: no tautological asserts, nothing the type checker already catches.
- Use the strongest assertion available: `toEqual(1)`, not `toBeGreaterThanOrEqual(1)`.
- A test's name states exactly what its final assertion checks.

# Git

- Don't commit, push, open a PR or merge until I ask. Approval covers only the step and PR I named. Exception: when I run `greploop` or `check-pr`, they may commit and push their fixes to that PR's branch without asking again.
- Give me one checkpoint per change, before the commit. Show it running (a working link or screenshots), and say what you didn't check, any new cost or production load, and who still has to approve. Then ask once for every step left (commit, PR, merge when ready), because I'd rather check once than say yes three times.
- "Merge when ready" means: merge once CI is green and Greptile gives the latest commit 5/5. Don't wait for TREX.
- Commit messages follow Conventional Commits, with breaking-change notes in the body.
- Don't mention AI tools or add AI co-author trailers in commits or PRs.
- Assign PRs to me.
- Squash-merge PRs in Greptile repos (`greptileai` GitHub org) and rebase-merge them in my personal projects. Delete the local and remote branches afterwards.
- After a PR merges, remove the worktrees you or your subagents made for it with `git worktree remove`, never `--force`. Save any gitignored notes first, because git deletes those without warning. If git refuses, tell me what is uncommitted.
