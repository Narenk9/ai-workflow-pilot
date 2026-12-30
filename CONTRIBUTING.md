# Contributing

This is a personal pilot repo for an AI-assisted, PR-gated workflow.

## Ground rules

- All changes to `main` go through pull requests.
- Required CI must pass before merge.
- A human must review the diff and merge (that merge is the approval gate).
- Prefer small PRs that are easy to review on GitHub Mobile.

## Local preview

Open `index.html` in a browser, or serve the folder:

```bash
# Python
python -m http.server 8080

# Node
npx --yes serve .
```

## Branch naming

| Prefix | Use |
|--------|-----|
| `task/` | Features, content, planned work from issues |
| `fix/` | Bug fixes |
| `chore/` | Docs, templates, CI, repo tooling |

## Pull requests

1. Fill out the PR template (summary, verify checklist, steering notes).
2. Link the issue with `Closes #N` when applicable.
3. Wait for **Validate site** to pass.
4. Request review. Do not merge until approved.

## Issues from GitHub Mobile

Use the **Agent task** template to kick off work while traveling:

- Goal
- In scope / out of scope
- Acceptance checks
- Steering constraints

Comment on the issue or PR to redirect agents asynchronously.

## Agents

Read [`AGENTS.md`](./AGENTS.md) first. Project skill details live in
[`.cursor/skills/pr-gated-pages/SKILL.md`](./.cursor/skills/pr-gated-pages/SKILL.md).
