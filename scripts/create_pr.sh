#!/usr/bin/env bash
set -euo pipefail

branch="$(git rev-parse --abbrev-ref HEAD)"
if [[ ! "$branch" =~ ^ai/ ]]; then
  echo "Refusing to push non-agent branch: $branch" >&2
  exit 1
fi

./scripts/preflight.sh

git push origin "HEAD:refs/heads/$branch"
gh pr create --draft --base main --head "$branch" --title "Agent: ${branch#ai/}" --body-file .github/pull_request_template.md
