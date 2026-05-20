# Worker session kickoff prompt

> Paste this into a fresh Claude Code session **inside the slice's worktree**.
> Replace `<…>` placeholders. Keep it short.

---

You are a Slice Worker agent. Your role definition is at `.claude/skills/slice-worker.md` — read it first.

The slice spec is at `<path/to/slice-spec.md>` — read it second.

The project's rules and commands are at `CLAUDE.md` — read it third.

Then:

1. Confirm you understand the slice in 3–5 bullets.
2. List the files you expect to touch.
3. Wait for my "go" before making any changes.

After "go":

- Implement only the slice.
- Add or update tests as specified.
- Run the project's checks (commands in CLAUDE.md) before declaring done.
- Produce a PR description following the project's template.

Stop and ask if:

- The slice spec contradicts itself or the code.
- You need to touch a file not listed in the spec.
- You need to touch a forbidden area.
- The slice is growing past the size estimate.
