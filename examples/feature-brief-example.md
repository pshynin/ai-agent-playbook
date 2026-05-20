# Feature brief: Star a note

## Goal

Let signed-in users star and unstar their notes. Starred state persists across reloads and devices.

## User story

As a signed-in user, I want to mark a note as starred, so I can find important notes faster.

## Constraints

- Must use the existing `requireOwner` authorization middleware. Do not introduce a new authorization mechanism.
- Schema change requires a migration; production migrations are gated.

## Acceptance criteria

- [ ] Clicking the star icon on a note toggles its starred state.
- [ ] Starred state persists after refresh.
- [ ] A user cannot star a note they don't own (server returns 403).

## Out of scope

- A "starred notes" filter view (future feature).
- Bulk star/unstar.
- Sharing starred notes with other users.

## Known risks

- Migration on a large `notes` table. Adding a nullable boolean column should be cheap, but confirm row count before applying.

## Files / areas likely involved

- `db/schema/notes.*`
- `db/migrations/`
- `server/routes/notes/`
- `web/components/NoteCard.*`

## Forbidden areas

- `server/auth/` — use existing middleware, do not modify.
- `db/migrations/` — touched only with explicit human approval (project default).

## Tests expected

- Server: endpoint happy path, non-owner forbidden, invalid input.
- Web: component renders both states, click toggles, revert on server error.

## Definition of done

- All acceptance criteria pass.
- Tests above present and passing.
- Reviewer agent: approve.
- Security agent: pass.
- Human merge.
- Migration applied in staging successfully before prod rollout.

## Open questions

- Should the star icon be filled or outlined when unstarred? (design preference — ask design team)
