# GitHub Repo Report

A small PowerShell script that uses the **GitHub REST API** to list a user's public repositories and save them as a CSV report.

I built it with AI assistance to practise PowerShell automation and working with REST APIs, two skills I use in system administration.

## What it shows

| Column | Meaning |
|---|---|
| Repository | Repository name |
| Language | Main programming language |
| Stars | Number of stars |
| Fork | Whether the repository is a fork |
| LastUpdated | Date of the last push |

## How to run

1. Download `github-repo-report.ps1`.
2. Open PowerShell in the same folder.
3. Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\github-repo-report.ps1
```

To check another user:

```powershell
powershell -ExecutionPolicy Bypass -File .\github-repo-report.ps1 -User another-username
```

The script prints a table and saves `repo-report-<user>.csv` in the same folder.

## Built with

- PowerShell (`Invoke-RestMethod`, `Export-Csv`)
- GitHub REST API (`GET /users/{username}/repos`)
