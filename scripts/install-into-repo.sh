#!/usr/bin/env bash
# Copy the playbook's skills, templates, and worktree helper into a target repo.
#
# Usage:
#   ./scripts/install-into-repo.sh /path/to/target-repo

set -euo pipefail

target="${1:-}"
if [[ -z "$target" ]]; then
  echo "Usage: $0 /path/to/target-repo"
  exit 1
fi

if [[ ! -d "$target/.git" ]]; then
  echo "Error: $target does not look like a git repo (no .git directory)."
  exit 1
fi

playbook_root="$(cd "$(dirname "$0")/.." && pwd)"

mkdir -p "$target/.claude/skills"
mkdir -p "$target/.claude/templates"
mkdir -p "$target/scripts"

cp "$playbook_root/skills/"*.md "$target/.claude/skills/"
cp "$playbook_root/templates/"*.md "$target/.claude/templates/"
cp "$playbook_root/scripts/new-slice.sh" "$target/scripts/"
chmod +x "$target/scripts/new-slice.sh"

# Only place CLAUDE.md.template at the root if no CLAUDE.md exists.
if [[ ! -f "$target/CLAUDE.md" ]]; then
  cp "$playbook_root/templates/CLAUDE.md.template" "$target/CLAUDE.md"
  echo "Wrote starter $target/CLAUDE.md — fill in the placeholders."
else
  echo "Existing CLAUDE.md left in place. Template available at .claude/templates/CLAUDE.md.template"
fi

cat <<EOF

Installed playbook into: $target

Next steps:
  1. Fill in $target/CLAUDE.md (commands, structure, forbidden areas, PR rules).
  2. Edit BASE_BRANCH at top of $target/scripts/new-slice.sh if not 'main'.
  3. Try one feature end-to-end. See the playbook's docs/03-workflow.md.
EOF
