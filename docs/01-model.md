# The Mental Model

You are not "using an AI." You are running a small team of agents on your codebase. Treat it like a team.

## Roles, not prompts

Each agent has one job. A Reviewer that also writes code is no longer a Reviewer — it has skin in the game and will defend its choices. A Worker that designs APIs ends up writing 800-line PRs that nobody can review.

Six roles cover most software work:

| Role | Owns | Does NOT |
|------|------|----------|
| **Architect** | Splitting work into slices, contracts, merge order | Write production code |
| **Slice Worker** | Implementing one slice end-to-end | Refactor outside the slice |
| **Reviewer** | Catching scope creep, bugs, drift | Rewrite the diff |
| **QA / Test** | Coverage gaps, edge cases | Touch production code |
| **Security** | Auth, secrets, injection, exposure | Style nits |
| **DevOps** | CI, deploy config, infra glue | App logic |

A human is always the seventh role: **Tech Lead**. The lead approves the brief, approves the slice plan, and merges PRs.

## Slices, not layers

Split features **vertically**: each slice goes db → api → ui → test for one user-visible behavior.

Do **not** split horizontally ("frontend slice", "backend slice", "test slice"). Horizontal slices look parallel but are not — the frontend slice blocks on the backend slice, the test slice blocks on both, and the PRs are coupled and unreviewable.

A good slice:

- Touches one user-visible behavior or one internal capability.
- Can be merged on its own without breaking anything.
- Is reviewable in 10–20 minutes (~300 LOC of real change, less is better).
- Has a test that proves it works.

## Context per agent, not shared

Each agent gets:

- The repo (via its own worktree).
- Its slice spec (one file).
- Its role skill (one file).

It does **not** get:

- Other agents' conversation history.
- The full feature brief unless it needs it.
- Slack threads, design docs, or planning chatter.

Why: agents condition on whatever you give them. Cross-pollination produces "the other agent already did X" hallucinations.

## Humans keep three powers

1. **Architecture decisions** — the Architect proposes, the human approves.
2. **Merge authority** — no agent merges its own PR.
3. **Production risk** — auth, billing, migrations, secrets, deploy config are touched only with explicit human approval, even if an agent thinks it should.
