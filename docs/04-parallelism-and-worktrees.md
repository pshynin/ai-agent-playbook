# Parallelism with Git Worktrees

The goal: multiple Claude sessions editing the same repo at the same time, without stepping on each other.

## Why worktrees, not branches alone

A branch alone means one working directory. Two Claude sessions in the same directory will fight over file state, run tests against each other's changes, and produce diffs that include each other's work.

A **worktree** is a separate working directory backed by the same Git history. Each worktree has its own branch checked out, its own file state, and its own Claude session. They never see each other's uncommitted work.

## The pattern

```
your-repo/                       # main checkout
  .git/
  ...

your-repo-slices/                # sibling directory for worktrees
  1-create-endpoint/             # worktree on branch slice/feature-x/1-create-endpoint
  2-add-ui/                      # worktree on branch slice/feature-x/2-add-ui
```

Use `../scripts/new-slice.sh` to create one. It:

1. Creates a branch from `main` (or a configured base).
2. Creates a worktree in a sibling directory.
3. Scaffolds the slice spec inside the worktree.
4. Prints the ready-to-paste worker kickoff.

## Rules

- **One agent per worktree.** Two agents in one worktree is the same problem as no worktrees.
- **Worktrees branch from a clean base**, not from each other. If slice 2 depends on slice 1, wait for slice 1 to merge, then branch slice 2 from the new main.
- **Delete worktrees after merge.** Use `./scripts/new-slice.sh --cleanup <slice>` or `git worktree remove`.
- **Don't share `node_modules` / `venv` across worktrees** unless your tooling is explicitly safe with that. Re-install per worktree.

## When NOT to parallelize

- Slices that touch the same files.
- Slices that depend on a contract not yet merged.
- Features with one unknown core piece — solve the unknown first in a single session, then parallelize.
