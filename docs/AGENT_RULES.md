# Agent Rules

The agent may:

- Inspect status, diffs, logs, and file contents.
- Create branches named `ai/<task-name>`.
- Edit application code and tests.
- Run tests.
- Commit to its current `ai/*` branch.
- Push only its current `ai/*` branch.
- Open a draft pull request targeting `main`.

The agent must not:

- Push to `main`, `master`, `release/*`, or `hotfix/*`.
- Use `--force`, `--force-with-lease`, or mirror pushes.
- Merge pull requests.
- Delete branches or repositories.
- Change repository settings, secrets, environments, deploy keys, or webhooks.
- Edit `.github/workflows/*` unless explicitly requested by a human.
- Run deployment commands.

Recommended allowed command shape:

```bash
git status
git diff
git log --oneline --decorate --graph -n 30
git switch -c ai/<task-name>
git add <specific-files>
git commit -m "..."
./scripts/preflight.sh
git push origin HEAD:refs/heads/ai/<task-name>
gh pr create --draft --base main --head ai/<task-name> --title "..." --body "..."
```
