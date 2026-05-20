# Slice spec: <slice title>

> One spec per slice. This is the entire context the Worker needs.

## Parent feature

<Link or name of the feature brief.>

## What this slice delivers

<1–3 sentences. The user-visible behavior or internal capability this slice adds.>

## Contract

<The interface this slice introduces or changes. Function signature, API shape, DB column, type definition, event name. Be precise.>

```
// example
type FooRequest = { id: string; mode: 'a' | 'b' };
function handleFoo(req: FooRequest): Promise<FooResponse>;
```

## Files expected to change

- `<path/to/file>` — <what changes>
- `<path/to/file>` — <what changes>

If you need to touch a file not listed here, stop and ask.

## Implementation notes

<Anything non-obvious. Algorithms, edge cases the Worker should handle, gotchas in the existing code.>

## Tests

- Happy path: <description>
- Failure path: <description>
- Edge cases: <list>

Test location: `<path/to/test/file>`

## Out of scope for this slice

- <Things that belong to other slices.>

## Forbidden areas

- <Anything in the project's CLAUDE.md forbidden list that the Worker might be tempted to touch. Explicit reminder.>

## Done when

- [ ] Contract implemented.
- [ ] Tests above pass.
- [ ] Project's typecheck, lint, build pass.
- [ ] PR description written.
- [ ] No unrelated changes in the diff.

## Size estimate

<small (≤100 LOC) | medium (100–300 LOC)>. If you exceed medium, stop and ask.

## Depends on

- <Slice N (must be merged first) | none>
