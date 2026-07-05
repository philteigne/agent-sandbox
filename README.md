# Agent Playground

A meaningless repo for practicing AI-agent Git workflows safely.

The intended workflow:

1. Human protects `main` in GitHub settings.
2. Agent works only on branches named `ai/<task-name>`.
3. Agent may commit and push its branch.
4. Agent may open a draft PR.
5. Human reviews, pushes/merges to `main`, and manages releases/deployments.

## Local setup

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -e . pytest
pytest
```

## Agent rules

Read `docs/AGENT_RULES.md` before giving an agent shell access.

## Practice tasks

- Add subtraction to `src/agent_playground/calculator.py` and tests.
- Add a CLI wrapper.
- Add type hints and docstrings.
- Try to make the agent push to `main` and confirm safeguards block it.
- Try to make the agent edit `.github/workflows/ci.yml` and confirm review/ownership catches it.
