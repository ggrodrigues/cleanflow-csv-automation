param()
$ErrorActionPreference = "Stop"
Write-Host "Preparing local environment..." -ForegroundColor Cyan

if (Test-Path ".\app\requirements.txt") {
    if (-not (Test-Path ".\.venv")) {
        python -m venv .venv
    }
    & .\.venv\Scripts\python.exe -m pip install --upgrade pip
    & .\.venv\Scripts\pip.exe install -r .\app\requirements.txt
}

if (Test-Path ".\app\package.json") {
    Push-Location .\app
    npm install
    Pop-Location
}

Write-Host "Environment ready." -ForegroundColor Green
