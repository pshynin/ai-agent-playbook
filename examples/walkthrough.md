# Walkthrough: shipping a small feature with the playbook

A concrete run-through. Imaginary project: a notes app. Feature: "let users star a note".

## 0. Human writes the brief

`docs/features/star-notes-brief.md` — see [`feature-brief-example.md`](feature-brief-example.md).

Five minutes. Three acceptance criteria. One forbidden area called out (the note ownership check lives in the auth layer — don't touch it).

## 1. Architect produces a slice plan

Fresh Claude session at repo root. Paste `prompts/architect-kickoff.md`, pointing at the brief.

Architect returns:

> **Slice 1.** Add `starred: boolean` column to `notes` table + migration. (forbidden — migrations — human approval required)
> **Slice 2.** Add `PATCH /notes/:id/star` endpoint. Contract: `{ starred: boolean } → 200 { id, starred }`. Authorization: existing `requireOwner` middleware.
> **Slice 3.** Add star toggle UI on note card. Optimistic update, revert on error.
>
> **Merge order:** 1 → 2 → 3. Slices 2 and 3 cannot run in parallel (3 needs the endpoint from 2).
> **Open questions:** Should starred notes appear in a separate filter view? (deferred to a future feature.)

Human reads, approves. Approves slice 1 explicitly because it's a migration.

## 2. Slice specs

Architect drafts three slice specs from the template. Human skims, approves. See [`slice-spec-example.md`](slice-spec-example.md) for slice 2.

## 3. Worker on slice 1

Slice 1 touches a migration → human runs it alone, in a single session, supervising. Worker writes the migration file and the column. Tests pass. PR opened. Reviewer agent run. Human merges.

## 4. Worker on slice 2

```
./scripts/new-slice.sh star-notes 2-endpoint
```

New worktree at `../notes-app-slices/2-endpoint`. Fresh Claude session. Paste `prompts/worker-start.md`.

Worker reads spec, confirms plan, gets "go", implements endpoint, adds tests (happy path, non-owner forbidden, invalid body), runs `npm test && npm run typecheck && npm run lint`, all green. Opens PR.

## 5. Reviewer + Security passes

Reviewer agent (fresh session, `prompts/reviewer-start.md`) — approve with one nit on error message wording.

Security agent (fresh session, `prompts/security-pass.md`) — pass. Notes that the `requireOwner` middleware was correctly used.

Human reviews using `templates/review-checklist.md`, merges.

## 6. Worker on slice 3

```
./scripts/new-slice.sh star-notes 3-ui
```

Branches from now-updated main (which includes slices 1 and 2).

Worker implements UI, optimistic update, revert on error. Tests added. PR opened.

Reviewer agent — approve.

Human merges. Feature done.

## What this avoided

- No 1500-line PR mixing schema, endpoint, and UI.
- No layer-split PRs that couldn't ship independently.
- Migration touched only with human in the loop.
- Each PR reviewable in <15 minutes.

## What it cost

- ~15 minutes writing the brief and reviewing the plan.
- Three Claude sessions for workers (one at a time here, since serial).
- Three reviewer sessions, one security session.

Net: probably the same wall-clock time as one giant session, but a feature that's actually safe to merge.

## When you would parallelize

If slices 2 and 3 had been independent (e.g., two different new endpoints), you would have run:

```
./scripts/new-slice.sh star-notes 2-endpoint-a
./scripts/new-slice.sh star-notes 2-endpoint-b
```

…opened two Claude Code sessions in the two worktrees, and let both Workers run simultaneously. Each in its own filesystem, each ignorant of the other.
