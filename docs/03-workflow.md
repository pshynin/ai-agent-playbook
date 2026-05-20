# The Workflow

End-to-end loop for one feature.

## 0. Human writes the feature brief

Use `../templates/feature-brief.md`. Five to fifteen minutes. If you can't write it, you don't understand the feature yet — don't start coding.

## 1. Architect produces a slice plan

Hand the brief to an Architect session (`../prompts/architect-kickoff.md`). Ask for:

- An ordered list of slices.
- A one-paragraph spec per slice (later expanded into a full slice spec).
- Risks and merge order.
- Slices that must be done serially vs. ones that can be parallel.

**Human checkpoint.** Read the plan. Reject splits that are too big, too small, or layer-based. Iterate with the Architect until the plan is right. **Do not skip this.**

## 2. For each slice, write a slice spec

Use `../templates/slice-spec.md`. The Architect can draft these; the human reviews them. Each spec is the entire context a Worker needs.

## 3. Start worker sessions in worktrees

```
./scripts/new-slice.sh feature-x 1-create-endpoint
./scripts/new-slice.sh feature-x 2-add-ui
```

Each worktree gets its own branch and its own Claude session. Workers do not see each other.

## 4. Workers implement and self-check

Each worker:

- Reads its slice spec.
- Implements only that slice.
- Runs the project's tests, typecheck, and lint.
- Writes a PR description using `../templates/pr-description.md`.

## 5. Reviewer agent runs against the PR

In a fresh session (not the worker's session), invoke the Reviewer skill with the diff and the slice spec. Use `../prompts/reviewer-start.md`. Get a verdict.

## 6. Optional QA and Security passes

- QA pass if tests look thin.
- Security pass if the slice touches auth, data, or new external surface.

## 7. Human reviews and merges

The human reads the Reviewer's verdict, spot-checks the diff using `../templates/review-checklist.md`, and merges. **No agent merges.**

## 8. Repeat for the next slice

Slices that depend on a previous merge wait. Independent slices keep running in parallel.

## When to stop and re-plan

- A slice grows beyond ~300 LOC of real change → stop, split, re-plan.
- A worker keeps hitting "the spec is wrong" → the brief was incomplete; go back to step 0.
- Two slices keep colliding on the same files → they should have been one slice; merge them.
