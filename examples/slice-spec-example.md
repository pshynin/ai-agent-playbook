# Slice spec: PATCH /notes/:id/star endpoint

## Parent feature

`examples/feature-brief-example.md`

## What this slice delivers

A server endpoint that toggles a note's `starred` flag. Owner-only.

## Contract

```
PATCH /notes/:id/star
  body:    { starred: boolean }
  200:     { id: string, starred: boolean }
  400:     invalid body
  403:     non-owner
  404:     note not found
```

Handler signature (TypeScript):

```ts
async function patchNoteStar(
  req: AuthedRequest<{ id: string }, { starred: boolean }>,
): Promise<{ id: string; starred: boolean }>
```

## Files expected to change

- `server/routes/notes/star.ts` — new file, handler.
- `server/routes/notes/index.ts` — register route.
- `server/routes/notes/__tests__/star.test.ts` — new file, tests.

## Implementation notes

- Use the existing `requireOwner` middleware. Do not roll your own auth check.
- Validate `starred` is a boolean at the request boundary. Return 400 if not.
- Update via the existing notes repository (`server/db/notes.ts`). Do not write SQL inline.

## Tests

- Happy path: owner toggles starred on, response 200, DB updated.
- Happy path: owner toggles starred off.
- Failure path: non-owner gets 403, DB unchanged.
- Failure path: missing/invalid body gets 400.

Test file: `server/routes/notes/__tests__/star.test.ts`

## Out of scope for this slice

- UI changes (slice 3).
- The migration adding the `starred` column (slice 1, already merged).
- A "starred notes" filter endpoint (future feature).

## Forbidden areas

- `server/auth/` — use `requireOwner`, do not modify it.
- Do not modify the migration files from slice 1.

## Done when

- [ ] Endpoint implemented per contract.
- [ ] All four tests above pass.
- [ ] `npm test`, `npm run typecheck`, `npm run lint` pass.
- [ ] PR description written.

## Size estimate

small (~80 LOC including tests).

## Depends on

- Slice 1 (migration) must be merged first.
