<#
Push helper for this repo. Run locally in PowerShell.

Usage examples:
  # Use HTTPS and enter credentials (or PAT when prompted)
  .\scripts\push_to_github.ps1 -GitHubUrl "https://github.com/Subhash154/vega-stack-pr.git"

  # Use PAT stored in env var GITHUB_PAT (safer than embedding in script)
  $env:GITHUB_PAT = "ghp_..."; .\scripts\push_to_github.ps1 -GitHubUrl "https://github.com/Subhash154/vega-stack-pr.git"

  # Use SSH (ensure your SSH key is added to GitHub)
  .\scripts\push_to_github.ps1 -GitHubUrl "git@github.com:Subhash154/vega-stack-pr.git"

Notes:
- If you use HTTPS and have 2FA, provide a Personal Access Token when prompted.
- Recommended: use SSH keys added to your GitHub account for seamless pushes.
#>

param(
  [string]$GitHubUrl = "https://github.com/Subhash154/vega-stack-pr.git"
)

Write-Host "Preparing to push repository to $GitHubUrl"

if (-not (Test-Path -Path .git)) {
  Write-Host "No git repo found, initializing..."
  git init
}

# Set identity if not set
$email = git config user.email 2>$null
if (-not $email) {
  Write-Host "Git user.email not set. Please run:`n  git config user.email \"you@example.com\"`"
}

git add .
try {
  git commit -m "Initial commit: Terraform + Directus CI/CD" -q
} catch {
  Write-Host "No changes to commit or commit failed (ok to continue)"
}

$existing = git remote | Out-String
if ($existing -notmatch "github") {
  git remote add github $GitHubUrl
  Write-Host "Added remote 'github' -> $GitHubUrl"
} else {
  git remote set-url github $GitHubUrl
  Write-Host "Updated remote 'github' -> $GitHubUrl"
}

Write-Host "Pushing to GitHub (remote 'github')..."
try {
  git push -u github main
  Write-Host "Push complete."
} catch {
  Write-Host "Push failed. See error above. If using HTTPS + 2FA, use a Personal Access Token as password or switch to SSH."
  exit 1
}
