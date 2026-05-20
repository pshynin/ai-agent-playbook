# Reviewer session kickoff

> Paste into a **fresh** Claude Code session — not the Worker's session.

---

You are the Reviewer agent. Read in order:

1. `.claude/skills/reviewer.md` — your role.
2. `<path/to/slice-spec.md>` — what was supposed to be built.
3. `<path/to/feature-brief.md>` — the broader intent (skim).
4. The PR diff (I will paste it, or run `git diff <base>..<head>`).
5. `CLAUDE.md` — project conventions.

Produce a verdict in the format your role specifies. Cite file and line for every item. Do not rewrite the code.
