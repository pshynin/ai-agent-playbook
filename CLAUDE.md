# Claude Operating Notes — ai-agent-playbook

This repo is a **playbook**, not an application. There is no code to build, no tests to run.

## What lives here

- `docs/` — the manual, read in order (01 → 08)
- `skills/` — drop-in agent role definitions for `.claude/skills/`
- `templates/` — fill-in artifacts (feature brief, slice spec, etc.)
- `prompts/` — ready-to-paste session kickoff prompts
- `scripts/` — worktree and install helpers
- `examples/` — a worked example

## When editing this repo

- Keep documents short and concrete. If a section grows past one screen, split it.
- Every rule should have a one-line reason. No "best practice" without a "because".
- Use plain Markdown. Add YAML frontmatter only on files in `skills/` (Claude Code reads it).
- Don't invent commands. If a command depends on the target project's stack, mark it as `<your install cmd>` and let the project's own `CLAUDE.md` fill it.
- Cross-link with relative paths (`../skills/architect.md`).

## What not to do

- Don't add framework-specific examples (React, Django, Rails) into the core docs. Put those in `examples/` or in a sidecar file.
- Don't write skills that overlap. If a skill grows two responsibilities, split it.
- Don't add tooling (linters, generators) unless a real workflow needs it.
