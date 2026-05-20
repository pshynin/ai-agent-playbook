# Anti-Patterns

What goes wrong in practice, and how to recognize it.

## The 2000-line PR

**Symptom:** a Worker returns with a giant diff that "implements the whole feature."

**Cause:** no Architect step, or the slice was too coarse.

**Fix:** reject the PR. Re-run the Architect with stricter slice size. Salvage tests if any.

## The layer split

**Symptom:** PR #1 is "backend for feature X", PR #2 is "frontend for feature X", PR #3 is "tests for feature X". Nothing works on its own.

**Cause:** the Architect split by layer.

**Fix:** re-plan as vertical slices. Each slice goes db → api → ui → test.

## The drift PR

**Symptom:** PR includes the slice changes plus rename of an unrelated module plus a "small refactor."

**Cause:** Worker had too much latitude, or the Reviewer agent was the same session.

**Fix:** ask for the diff minus the drift. Add "no unrelated changes" to the slice spec and to the project `CLAUDE.md`.

## The phantom dependency

**Symptom:** Worker says "I'll use the helper from the other slice." That slice isn't merged yet.

**Cause:** Worker saw context it should not have, or worktree branched from another slice's branch.

**Fix:** branch slices from merged base. Don't let Workers read other slices' specs.

## The yes-man Reviewer

**Symptom:** Reviewer agent approves everything.

**Cause:** Reviewer was in the Worker's session, or the role prompt was too generous.

**Fix:** always run Reviewer in a fresh session. Sharpen the role skill to require concrete line references for any verdict.

## The over-eager security agent

**Symptom:** Security review returns 40 "potential" issues, most theoretical.

**Cause:** prompt rewards thoroughness over precision.

**Fix:** require separation into **blocking** vs. **non-blocking** with one-line rationale each. Discard the non-blocking list if it isn't actionable.

## The forbidden area drive-by

**Symptom:** PR touches `auth/middleware.ts` "while it was nearby."

**Cause:** Worker didn't stop at the forbidden area.

**Fix:** enforce in the project's `CLAUDE.md`. Add the path explicitly. Reject the PR.

## The infinite-context Architect

**Symptom:** Architect tries to read the entire codebase before producing a plan.

**Cause:** brief was vague.

**Fix:** sharpen the brief. Point the Architect at specific files or modules. If you truly don't know where the feature lives, that's a research task — do that first as a one-shot, then plan.
