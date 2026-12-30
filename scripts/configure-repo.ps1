# Configures GitHub Pages + a main-branch ruleset for this pilot repo.
# Prerequisites: gh authenticated, current directory is the repo clone.
#   pwsh ./scripts/configure-repo.ps1

$ErrorActionPreference = "Stop"

$repo = gh repo view --json nameWithOwner -q .nameWithOwner
if (-not $repo) {
  throw "Could not resolve current GitHub repository. Run from a clone with origin set."
}

Write-Host "Configuring repository: $repo"

$pagesBody = @{
  build_type = "workflow"
  source = @{
    branch = "main"
    path = "/"
  }
} | ConvertTo-Json -Depth 5

$pagesOk = $false
try {
  $pagesBody | gh api -X POST "repos/$repo/pages" `
    -H "Accept: application/vnd.github+json" `
    --input - 2>$null
  $pagesOk = $true
  Write-Host "Enabled GitHub Pages (Actions)."
} catch {
  $pagesOk = $false
}

if (-not $pagesOk) {
  $pagesBody | gh api -X PUT "repos/$repo/pages" `
    -H "Accept: application/vnd.github+json" `
    --input -
  Write-Host "Updated GitHub Pages to Actions build."
}

# Solo-friendly gate: PR + required CI. Your merge on the PR is the approval.
# (Required approving reviews of 1 deadlocks a single-committer personal repo.)
$rulesetObject = @{
  name = "Protect main"
  target = "branch"
  enforcement = "active"
  conditions = @{
    ref_name = @{
      include = @("refs/heads/main")
      exclude = @()
    }
  }
  rules = @(
    @{ type = "deletion" },
    @{ type = "non_fast_forward" },
    @{
      type = "pull_request"
      parameters = @{
        required_approving_review_count = 0
        dismiss_stale_reviews = $true
        require_code_owner_review = $false
        require_last_push_approval = $false
        required_review_thread_resolution = $false
      }
    },
    @{
      type = "required_status_checks"
      parameters = @{
        strict_required_status_checks_policy = $true
        required_status_checks = @(
          @{ context = "Validate site" }
        )
      }
    }
  )
  bypass_actors = @()
}

$rulesetJson = $rulesetObject | ConvertTo-Json -Depth 8
$existing = gh api "repos/$repo/rulesets" --jq '.[] | select(.name=="Protect main") | .id' 2>$null

if ($existing) {
  Write-Host "Updating existing ruleset id $existing"
  $rulesetJson | gh api -X PUT "repos/$repo/rulesets/$existing" `
    -H "Accept: application/vnd.github+json" `
    --input -
} else {
  Write-Host "Creating ruleset Protect main"
  $rulesetJson | gh api -X POST "repos/$repo/rulesets" `
    -H "Accept: application/vnd.github+json" `
    --input -
}

# Handy labels for mobile issue steering
$labels = @(
  @{ name = "agent-task"; color = "0F6B5C"; description = "Work for an AI agent to implement via PR" },
  @{ name = "bug"; color = "D73A4A"; description = "Something is broken" },
  @{ name = "docs"; color = "0075CA"; description = "Documentation only" }
)

foreach ($label in $labels) {
  $body = $label | ConvertTo-Json
  try {
    $body | gh api -X POST "repos/$repo/labels" `
      -H "Accept: application/vnd.github+json" `
      --input - 2>$null | Out-Null
    Write-Host "Created label $($label.name)"
  } catch {
    $body | gh api -X PATCH "repos/$repo/labels/$($label.name)" `
      -H "Accept: application/vnd.github+json" `
      --input - | Out-Null
    Write-Host "Updated label $($label.name)"
  }
}

Write-Host "Done. Confirm Pages + Rulesets under repository Settings."
