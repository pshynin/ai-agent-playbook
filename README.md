# AI Agent Playbook

A reusable operating manual for running multiple Claude Code agents in parallel on real software projects — without creating chaos, giant PRs, or unsafe changes.

This is not a framework. It is a set of conventions, role definitions, templates, and scripts you copy into your repo and adapt.

## What this gives you

- **Six agent roles** with clear boundaries (Architect, Slice Worker, Reviewer, QA, Security, DevOps).
- **A workflow** that splits features into small vertical slices each agent can finish in one focused session.
- **Templates** for feature briefs, slice specs, worker prompts, PR descriptions, and review checklists.
- **Worktree scripts** so multiple agents work on the same repo without stepping on each other.
- **A per-project `CLAUDE.md` scaffold** so each repo states its rules once, not per agent.

## When to use it

Use it when you want more than one Claude session running at a time, or when one Claude session is producing PRs too big or too entangled to review safely.

If you are doing a quick one-off edit, you do not need this.

## Repo layout

```
docs/         the manual — read in order (01 → 08)
skills/       drop-in agent role definitions for .claude/skills/
templates/    fill-in artifacts (feature brief, slice spec, etc.)
prompts/      ready-to-paste session kickoff prompts
scripts/      worktree and install helpers
examples/     a worked example
```

## How to use it on your project

1. Read [`docs/01-model.md`](docs/01-model.md) — the mental model (10 min).
2. Read [`docs/03-workflow.md`](docs/03-workflow.md) — the end-to-end loop.
3. Run `./scripts/install-into-repo.sh /path/to/your-repo`. This copies skills, templates, and the worktree helper into your project, and seeds a starter `CLAUDE.md` if one is missing.
4. Fill in your project's `CLAUDE.md` (commands, structure, forbidden areas).
5. Write your first feature brief using `templates/feature-brief.md`.
6. Hand it to an Architect agent using `prompts/architect-kickoff.md`.

See [`examples/walkthrough.md`](examples/walkthrough.md) for a concrete run-through.

## What this playbook assumes

- You use Git.
- You use Claude Code (CLI, IDE, or web).
- You have a way to open PRs (GitHub, GitLab, or similar).
- You want humans to keep architectural and merge authority.

Everything else — language, framework, CI, deploy target — is project-specific. See [`docs/08-adapting.md`](docs/08-adapting.md).
