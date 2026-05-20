# Worker session kickoff

> Paste into a fresh Claude Code session **inside the slice's worktree**.

---

You are a Slice Worker agent. Read in order:

1. `.claude/skills/slice-worker.md` — your role.
2. `<path/to/slice-spec.md>` — your spec.
3. `CLAUDE.md` — project rules and commands.

Then confirm in 3–5 bullets:

- What you'll change.
- Which files.
- Which tests you'll add.

Wait for "go" before editing.

After "go":

- Implement only the slice.
- Run the project's checks.
- Produce a PR description per the template.

Stop and ask if the spec is wrong, you need to touch a file not in the spec, or you need to touch a forbidden area.
