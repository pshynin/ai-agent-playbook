#!/usr/bin/env bash
# Create a git worktree + branch for a slice and scaffold its spec.
#
# Usage:
#   ./scripts/new-slice.sh <feature-slug> <slice-slug>
#   ./scripts/new-slice.sh --cleanup <slice-slug>
#
# Edit BASE_BRANCH below to match your project's trunk if it's not "main".

set -euo pipefail

BASE_BRANCH="${BASE_BRANCH:-main}"
WORKTREE_DIR="${WORKTREE_DIR:-../$(basename "$(pwd)")-slices}"
SLICE_SPEC_TEMPLATE="${SLICE_SPEC_TEMPLATE:-.claude/templates/slice-spec.md}"

usage() {
  cat <<EOF
Usage:
  $0 <feature-slug> <slice-slug>          Create a worktree + branch + spec scaffold.
  $0 --cleanup <slice-slug>               Remove the worktree and delete its branch.

Environment overrides:
  BASE_BRANCH              Default: main
  WORKTREE_DIR             Default: ../<repo>-slices
  SLICE_SPEC_TEMPLATE      Default: .claude/templates/slice-spec.md
EOF
  exit 1
}

if [[ "${1:-}" == "--cleanup" ]]; then
  slice="${2:-}"
  [[ -z "$slice" ]] && usage
  wt="$WORKTREE_DIR/$slice"
  if [[ -d "$wt" ]]; then
    git worktree remove "$wt"
  fi
  branch=$(git branch --list "slice/*/$slice" | head -n1 | tr -d ' *')
  if [[ -n "$branch" ]]; then
    git branch -D "$branch" || true
  fi
  echo "Cleaned up slice: $slice"
  exit 0
fi

feature="${1:-}"
slice="${2:-}"
[[ -z "$feature" || -z "$slice" ]] && usage

branch="slice/$feature/$slice"
wt="$WORKTREE_DIR/$slice"

mkdir -p "$WORKTREE_DIR"

git fetch --quiet origin "$BASE_BRANCH" 2>/dev/null || true
git worktree add -b "$branch" "$wt" "$BASE_BRANCH"

# Scaffold the slice spec inside the worktree if the template exists.
if [[ -f "$SLICE_SPEC_TEMPLATE" ]]; then
  mkdir -p "$wt/.slice"
  cp "$SLICE_SPEC_TEMPLATE" "$wt/.slice/spec.md"
  echo "Slice spec scaffold: $wt/.slice/spec.md"
fi

cat <<EOF

Worktree ready.

  cd $wt

Then start a Claude Code session and paste:

  Read .claude/skills/slice-worker.md, then .slice/spec.md, then CLAUDE.md.
  Confirm the plan in 3-5 bullets and wait for "go".

When done:
  git push -u origin $branch
  open a PR against $BASE_BRANCH

To clean up after merge:
  $0 --cleanup $slice
EOF
