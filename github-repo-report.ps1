<#
  GitHub Repo Report
  Lists the public repositories of a GitHub user with the GitHub REST API
  and saves the result as a CSV file next to this script.

  Usage:
    powershell -ExecutionPolicy Bypass -File .\github-repo-report.ps1
    powershell -ExecutionPolicy Bypass -File .\github-repo-report.ps1 -User another-username
#>

param(
    [string]$User = "cenkaymartin"
)

$uri = "https://api.github.com/users/$User/repos?per_page=100&sort=updated"
$headers = @{
    "User-Agent" = "github-repo-report"
    "Accept"     = "application/vnd.github+json"
}

try {
    $repos = Invoke-RestMethod -Uri $uri -Headers $headers -ErrorAction Stop
}
catch {
    Write-Error "Could not reach the GitHub API: $($_.Exception.Message)"
    exit 1
}

$report = foreach ($repo in $repos) {
    $lastUpdated = ""
    if ($repo.pushed_at) {
        $lastUpdated = ([datetime]$repo.pushed_at).ToString("yyyy-MM-dd")
    }

    [PSCustomObject]@{
        Repository  = $repo.name
        Language    = $repo.language
        Stars       = $repo.stargazers_count
        Fork        = $repo.fork
        LastUpdated = $lastUpdated
    }
}

$report | Format-Table -AutoSize

$folder = $PSScriptRoot
if (-not $folder) { $folder = (Get-Location).Path }
$csvPath = Join-Path $folder "repo-report-$User.csv"

$report | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
Write-Host "Report saved to $csvPath"
