# Configures GitHub Pages + branch protection for this pilot repo.
# Prerequisites: gh authenticated, current directory is the repo clone.
#   powershell -ExecutionPolicy Bypass -File ./scripts/configure-repo.ps1

$ErrorActionPreference = "Stop"

$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
  [System.Environment]::GetEnvironmentVariable("Path", "User")

$repo = gh repo view --json nameWithOwner -q .nameWithOwner
if (-not $repo) {
  throw "Could not resolve current GitHub repository. Run from a clone with origin set."
}

Write-Host "Configuring repository: $repo"

# Pages: deploy from GitHub Actions
gh api -X POST "repos/$repo/pages" `
  -H "Accept: application/vnd.github+json" `
  -f build_type=workflow 2>$null
if ($LASTEXITCODE -ne 0) {
  Write-Host "Pages may already exist; verifying..."
}
gh api "repos/$repo/pages" --jq '"Pages: " + .html_url + " (" + .build_type + ")"'

# Classic branch protection (reliable on personal repos)
$protectionPath = Join-Path $PSScriptRoot "branch-protection.json"
gh api -X PUT "repos/$repo/branches/main/protection" `
  -H "Accept: application/vnd.github+json" `
  --input $protectionPath
Write-Host "Applied branch protection on main (PR + Validate site)."

# Handy labels for mobile issue steering
$labels = @(
  @{ name = "agent-task"; color = "0F6B5C"; description = "Work for an AI agent to implement via PR" },
  @{ name = "bug"; color = "D73A4A"; description = "Something is broken" },
  @{ name = "docs"; color = "0075CA"; description = "Documentation only" }
)

foreach ($label in $labels) {
  $tmp = New-TemporaryFile
  ($label | ConvertTo-Json) | Set-Content -Path $tmp -Encoding UTF8
  gh api -X POST "repos/$repo/labels" -H "Accept: application/vnd.github+json" --input $tmp 2>$null | Out-Null
  if ($LASTEXITCODE -ne 0) {
    gh api -X PATCH "repos/$repo/labels/$($label.name)" -H "Accept: application/vnd.github+json" --input $tmp 2>$null | Out-Null
  }
  Remove-Item $tmp -Force
  Write-Host "Label ready: $($label.name)"
}

Write-Host "Done. Confirm Pages + Branches protection under repository Settings."
