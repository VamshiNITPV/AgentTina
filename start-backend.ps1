# Kill all existing Node processes
Get-Process -Name node -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Get-Process -Name npm -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

Write-Host "Waiting for processes to clear..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Navigate to project
cd 'C:\Users\vamsh\OneDrive\Desktop\AgentTina'

# Build
Write-Host "Building TypeScript..." -ForegroundColor Cyan
npm run build 2>&1 | Select-String "error" -ErrorAction SilentlyContinue

# Start server
Write-Host "Starting server on port 3000..." -ForegroundColor Cyan
node dist/index.js 2>&1
