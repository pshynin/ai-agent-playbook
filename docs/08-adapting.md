# Adapting This Playbook to Your Project

The playbook is intentionally tech-agnostic. Adapting it to a real repo takes about 30 minutes.

## Step 1: Run the installer

```
./scripts/install-into-repo.sh /path/to/your-repo
```

This copies the skills into `.claude/skills/`, the templates into `.claude/templates/`, and `new-slice.sh` into `scripts/`. If your repo has no `CLAUDE.md`, it drops in the starter template.

## Step 2: Fill in `CLAUDE.md`

Open the new `CLAUDE.md` and fill the placeholders:

- Tech stack and versions.
- Install / run / test / typecheck / lint / build commands.
- Project structure (3–10 lines).
- Forbidden paths (auth, billing, migrations, etc.).
- PR size cap.

If you don't know a command, find it in `package.json`, `Makefile`, CI config, or the README. **Don't invent.**

## Step 3: Configure the worktree script

Edit the top of `scripts/new-slice.sh` if your base branch isn't `main`:

```bash
BASE_BRANCH="${BASE_BRANCH:-main}"   # change if you use develop, trunk, etc.
```

## Step 4: Try one feature end-to-end

Pick a small feature. Write the brief. Run the Architect. Review the plan. Run one Worker. Review the PR. Merge.

If that loop felt clean, scale up to two parallel Workers. If it felt rough, the issue is almost always the brief — sharpen it before adding more agents.

## Project-specific customization points

- **Forbidden paths** — different per project.
- **PR size cap** — adjust to your team's review tolerance.
- **Test commands** — fill into `CLAUDE.md`.
- **Reviewer focus areas** — add a "this project specifically cares about X" note to `.claude/skills/reviewer.md`.
- **Slice spec template** — extend with project-specific sections (e.g., "Feature flag name").
- **Base branch** — set in `new-slice.sh`.

## What NOT to customize

- **The role separation.** Don't merge Architect + Worker. Don't merge Worker + Reviewer.
- **Vertical slicing.** Even if your project "is mostly backend," slice vertically — backend feature → its tests → its docs is still vertical.
- **Human merge authority.**
