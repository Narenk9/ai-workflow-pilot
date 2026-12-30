# AI Workflow Pilot

Personal pilot repository for a **PR-gated**, AI-assisted development workflow
with a live static site on **GitHub Pages**.

## Live site

After the first successful deploy from `main`, the site is published at:

`https://<your-github-username>.github.io/<repo-name>/`

(Replace placeholders after the repository is created.)

## Why this repo exists

Practice a dual-mode workflow:

| Context | How you work |
|---------|----------------|
| Laptop (Cursor) | Full local editing, agents, commits, PR creation |
| Travel (GitHub Mobile) | Open task issues, review diffs, comment to steer, approve/merge |

Every change to `main` requires a pull request, green CI, and your approval.

## Project layout

```
index.html                 # Static page
styles.css
script.js
AGENTS.md                  # Pinned agent instructions
CONTRIBUTING.md            # Human + agent contributing guide
.cursor/skills/            # In-repo Cursor skill (pinned with the repo)
.github/workflows/         # Validate + deploy Pages
.github/ISSUE_TEMPLATE/    # Mobile-friendly task/bug templates
.github/PULL_REQUEST_TEMPLATE.md
```

## Local preview

```bash
python -m http.server 8080
```

Then open `http://localhost:8080`.

## CI / Pages

Workflow: `.github/workflows/pages.yml`

- On **pull requests**: validate required files and HTML smoke checks
- On **push to `main`**: validate, then deploy to GitHub Pages

## Protection model

Repository ruleset on `main` (applied by `scripts/configure-repo.ps1`):

- Require a pull request before merging
- Require the **Validate site** status check
- Block force pushes and deletions
- Your merge on the PR is the explicit approval gate (solo-friendly; no second reviewer deadlock)

See [`SETUP.md`](./SETUP.md) for the one-time GitHub configuration steps.

## Start work from your phone

1. GitHub Mobile → Issues → New → **Agent task**
2. Fill Goal / Scope / Acceptance
3. On laptop (or a cloud agent), implement on a branch and open a PR
4. Review, comment, approve, and merge from GitHub Mobile when ready

## License

Private personal pilot — no license published unless you add one.
