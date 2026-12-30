---
name: pr-gated-pages
description: >-
  Runs the PR-gated GitHub Pages pilot workflow for this repo: branch from main,
  make minimal static-site changes, validate, open a PR, and wait for human
  approval. Use when implementing issues/tasks, editing the site, updating CI
  or templates, or when the user mentions GitHub Mobile steering, Pages, or
  pull requests in this repository.
---

# PR-gated Pages workflow

Pinned in-repo skill. Follow this instead of unpinned external prompts.

## Do this every time

1. Sync with `main` and create a scoped branch (`task/`, `fix/`, or `chore/`).
2. Change only what the request needs.
3. Keep the static site working: `index.html` + `styles.css` + `script.js`.
4. Push and open a PR with the repo template filled in.
5. Confirm CI job **Validate site** passes.
6. Leave the PR for human review/merge on desktop or GitHub Mobile.
   **Do not merge** unless the human explicitly asks you to after they have reviewed.

## Validation expectations

CI checks that core files exist and that `index.html` references the stylesheet
and script. Locally, at least confirm those files are present and the HTML
still has a doctype/title.

## Mobile steering loop

If the human comments on the PR or issue from GitHub Mobile:

- Treat comments as authoritative scope updates
- Reply briefly, then push follow-up commits to the same branch
- Update the PR summary if the goal changed

## Safety

- No direct commits to `main`
- No secrets in the tree
- No weakening of rulesets/branch protection without an explicit dedicated request
- No force-push to `main`

## Related docs

- [AGENTS.md](../../../AGENTS.md)
- [CONTRIBUTING.md](../../../CONTRIBUTING.md)
