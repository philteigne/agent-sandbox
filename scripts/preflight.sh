#!/usr/bin/env bash
set -euo pipefail

branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)"

if [[ "$branch" == "main" || "$branch" == "master" ]]; then
  echo "Refusing to run agent preflight on protected branch: $branch" >&2
  exit 1
fi

if [[ ! "$branch" =~ ^ai/ ]]; then
  echo "Agent branches must start with ai/. Current branch: $branch" >&2
  exit 1
fi

if git diff --name-only --cached | grep -E '^\.github/workflows/' >/dev/null; then
  echo "Workflow changes are staged. Human review required before agent commit." >&2
  exit 1
fi

pytest
