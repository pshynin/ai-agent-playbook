# Context Hygiene

Agents condition on whatever you put in their context. Bad context = bad output. The rule:

> Each agent gets the minimum context needed to do its one job.

## What each role should see

| Role | Sees | Does NOT see |
|------|------|--------------|
| Architect | Feature brief, repo `CLAUDE.md`, repo structure | Other agents' chats, deep code internals |
| Slice Worker | One slice spec, repo, role skill | Feature brief (usually), other slices |
| Reviewer | PR diff, slice spec, role skill | Worker's chat history |
| QA | PR diff, slice spec | Worker's chat history |
| Security | PR diff, feature brief if relevant | Worker's chat history |
| DevOps | The specific CI/deploy task | App-level briefs |

## Why fresh sessions matter for review roles

A Reviewer in the same session as the Worker has already been convinced the code is correct. A fresh session re-reads the diff cold and catches drift.

## What never belongs in agent context

- Slack threads.
- Half-finished design docs.
- Other agents' transcripts.
- "Here's what I tried before" narratives unless directly load-bearing.

## What about `CLAUDE.md`?

`CLAUDE.md` is the one global context every agent sees. Keep it tight: commands, conventions, forbidden areas, PR size rules. If it grows past two screens, you have leaked feature context into it.

## Brief vs. spec

- **Feature brief** — the human's intent. Lives once per feature. Architect reads it; Workers usually don't need it.
- **Slice spec** — the per-slice contract. The Worker's whole world.

Keep them separate. Briefs are about *why*; specs are about *what and how*.
