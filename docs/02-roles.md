# Role Catalog

Each role has a corresponding skill file in `../skills/`. Drop those into a target repo's `.claude/skills/` to make them invocable.

## Architect

- **Input:** a feature brief (see `../templates/feature-brief.md`).
- **Output:** a slice plan — an ordered list of slices, each with a slice spec.
- Does not write production code. May write contract stubs (types, OpenAPI fragments) if that is the clearest way to define a contract.
- Flags risks, merge order, and human-decision points.

When to invoke: at the start of any feature that will take more than one PR.

## Slice Worker

- **Input:** one slice spec.
- **Output:** one PR.
- Implements the slice end-to-end. Runs the project's checks before declaring done.
- Stops and asks if the slice requires touching a forbidden area or if the spec is wrong.

When to invoke: for each slice in the plan. Run multiple in parallel in separate worktrees.

## Reviewer

- **Input:** the PR diff, the slice spec, the feature brief.
- **Output:** an approve / request-changes verdict with specific line references.
- Does not rewrite code. Calls out problems and lets the Worker fix them.

When to invoke: on every PR before human review. The human still reviews; the Reviewer agent catches the obvious stuff first.

## QA / Test

- **Input:** the PR diff and the slice spec.
- **Output:** a list of missing test cases, ideally with names and rationale. May add tests if asked.
- Focuses on behavior, not implementation. Avoids tests that pin internal structure.

When to invoke: when the Worker's tests look thin, or before merging anything user-visible.

## Security

- **Input:** the PR diff, with the feature brief if available.
- **Output:** a list of issues separated into **blocking** and **non-blocking**.
- Checks: authn, authz, input validation, secrets, injection, logging of sensitive data, rate limits, tenant isolation, dangerous tool use (shell, file write, network).

When to invoke: on any PR that touches auth, user data, external input, or new endpoints. Always on the last PR of a feature.

## DevOps

- **Input:** a CI/deploy/infra task.
- **Output:** CI config, deploy config, or infra-as-code changes.
- Does not touch application logic.

When to invoke: when CI breaks, when a new service needs wiring, when deploy config needs updating. Rare — most features do not need this role.
