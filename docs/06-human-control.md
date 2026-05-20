# Where the Human Stays in Control

Agents are fast, confident, and wrong sometimes. Three control points are non-negotiable.

## 1. Architecture approval

The Architect proposes a slice plan. A human reads it before any Worker starts. Reject plans that:

- Have slices > ~300 LOC of expected change.
- Split by layer (frontend/backend/tests).
- Skip the contract definition.
- Have unclear merge order.

Five minutes here saves hours of bad PRs.

## 2. Merge authority

No agent merges its own PR. No agent merges another agent's PR. A human clicks merge.

Reviewer agents *recommend*. Humans *decide*.

## 3. Production-risk areas

The following are touched only with **explicit, in-the-moment human approval**, even if a slice spec mentions them:

- Authentication and authorization code.
- Billing and payment code.
- Database migrations (schema changes, backfills, data migrations).
- Secrets, credentials, key management.
- Deployment configuration (Terraform, k8s, CI deploy steps).
- Production environment variables and feature flags.
- Anything labelled `// DO NOT TOUCH WITHOUT REVIEW` or equivalent.

If a Worker thinks it needs to touch one of these, it **stops and asks**. This rule overrides the slice spec.

List the project-specific forbidden paths in the project's `CLAUDE.md`. The Worker skill instructs the agent to refuse changes there without approval.

## A note on autonomy levels

The playbook is designed for **supervised autonomy**: agents work independently inside a slice, but humans approve plans and merges. You can dial autonomy up (auto-merge low-risk slices) or down (human reviews every diff line) by adjusting the workflow, not the agents.
