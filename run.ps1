# One-command launcher for PulseMeet (AI Meeting Intelligence)
$ErrorActionPreference = "Stop"

$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectDir

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "Creating Python virtual environment (.venv)..." -ForegroundColor Cyan
    python -m venv .venv
}

Write-Host "Ensuring dependencies are installed..." -ForegroundColor Cyan
& ".\.venv\Scripts\pip.exe" install -q -r requirements.txt

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env from .env.example (running in Demo Mode until you add GEMINI_API_KEY)." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Starting PulseMeet at http://127.0.0.1:8000 ..." -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server." -ForegroundColor DarkGray
Write-Host ""

& ".\.venv\Scripts\python.exe" -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
