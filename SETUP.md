# Post-install setup checklist

Use this after **Git** and **GitHub CLI (`gh`)** are installed and working in a new terminal.

## 1. Authenticate GitHub CLI

```powershell
gh auth login
```

Choose GitHub.com → HTTPS → login via browser. Confirm:

```powershell
gh auth status
```

## 2. Create the remote repo and push

From this project folder (after local `main` has the initial commit):

```powershell
gh repo create ai-workflow-pilot --private --source=. --remote=origin --push
```

Prefer `--public` so GitHub Pages is available on a free personal account.
Private Pages needs GitHub Pro.

## 3. Enable Pages + protect `main`

```powershell
pwsh ./scripts/configure-repo.ps1
```

This turns on **GitHub Pages (Actions)** and classic **branch protection** on `main`:

- Pull request required
- Required status check: `Validate site`
- Force-push / deletion blocked (including for admins)
- Your merge click on the PR is the explicit approval gate

## 4. Confirm

1. Actions tab: first workflow on `main` should validate and deploy
2. Settings → Pages: source = GitHub Actions
3. Settings → Branches: `main` protection rule is active
4. Open https://narenk9.github.io/ai-workflow-pilot/

## 5. Mobile dry-run

1. Phone: GitHub Mobile → New Issue → **Agent task**
2. Laptop/agent: implement on a branch → open PR
3. Phone: review Files, wait for CI, comment if needed, merge
