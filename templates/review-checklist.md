# PR review checklist (for AI-generated PRs)

> Use this for both the Reviewer agent run and the human spot-check.
> Tick items as you confirm them. Items that fail → request changes.

## Spec alignment
- [ ] PR title and description reference the slice spec.
- [ ] Diff implements the slice and only the slice.
- [ ] Contract in the diff matches the contract in the spec.
- [ ] Any deviation from the spec is called out in the PR description.

## Scope
- [ ] No unrelated refactors.
- [ ] No file renames or reformats outside the slice.
- [ ] No new top-level directories or patterns introduced without justification.
- [ ] No drive-by dependency additions.

## Correctness
- [ ] No obvious bugs (off-by-one, swallowed errors, wrong branch).
- [ ] Error handling matches the project's conventions.
- [ ] No `TODO`/`FIXME` left in code paths the slice claims to deliver.

## Tests
- [ ] Tests exist for the slice's behavior.
- [ ] Happy path covered.
- [ ] Edge cases from the spec covered.
- [ ] Tests assert behavior, not implementation details.
- [ ] Test suite passes locally / in CI.

## Security
- [ ] No secrets in the diff.
- [ ] User input validated at boundaries.
- [ ] Auth check present on new endpoints / actions.
- [ ] Authorization check present where relevant (object / tenant level).
- [ ] No sensitive data logged.
- [ ] If non-trivial, Security agent has been run and passed.

## Forbidden areas
- [ ] No changes to auth, billing, migrations, secrets, deploy config — or, if there are, they have explicit human approval recorded in the PR.

## Project hygiene
- [ ] Lint, typecheck, and build pass.
- [ ] No `console.log` / debug prints / commented-out code.
- [ ] Imports cleaned.

## Sign-off
- [ ] Reviewer agent: <approve | request-changes>
- [ ] QA agent: <adequate | thin> (run if test coverage looked sparse)
- [ ] Security agent: <pass | block> (run if security-relevant)
- [ ] Human reviewer: <approve | request-changes>
