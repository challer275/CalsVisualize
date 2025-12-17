# CalcVisualize - Start Development Servers
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CalcVisualize Development Servers" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Set execution policy for this session
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Refresh PATH
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Check for Node.js
Write-Host "Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node -v
    $npmVersion = npm -v
    Write-Host "[OK] Node.js $nodeVersion" -ForegroundColor Green
    Write-Host "[OK] NPM $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js not found. Install from https://nodejs.org/" -ForegroundColor Red
    pause
    exit
}

Write-Host ""
Write-Host "Starting servers..." -ForegroundColor Yellow
Write-Host "Backend: http://localhost:5000" -ForegroundColor Cyan
Write-Host "Frontend: http://localhost:3000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop both servers" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Start backend in background job
$backendJob = Start-Job -ScriptBlock {
    Set-Location "d:\xampp\htdocs\CalcVisualize\backend"
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
    npm run dev
}

Write-Host "Backend server starting..." -ForegroundColor Green

# Wait a moment for backend to start
Start-Sleep -Seconds 3

# Start frontend in foreground
Set-Location "d:\xampp\htdocs\CalcVisualize\frontend"
Write-Host "Frontend server starting..." -ForegroundColor Green
Write-Host ""

try {
    npm start
} finally {
    # Cleanup: Stop backend job when frontend stops
    Write-Host ""
    Write-Host "Stopping servers..." -ForegroundColor Yellow
    Stop-Job -Job $backendJob
    Remove-Job -Job $backendJob
    Write-Host "Servers stopped." -ForegroundColor Green
}
