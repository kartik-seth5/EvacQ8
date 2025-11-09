# EvacQ8 with ResQLink Integration Startup Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting EvacQ8 with ResQLink Integration" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Go is installed
$goInstalled = Get-Command go -ErrorAction SilentlyContinue
if (-not $goInstalled) {
    Write-Host "ERROR: Go is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Go from https://golang.org/dl/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if ResQLink directory exists
if (-not (Test-Path "ResQLink")) {
    Write-Host "ERROR: ResQLink directory not found" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if go.mod exists
if (-not (Test-Path "ResQLink\go.mod")) {
    Write-Host "ERROR: go.mod not found in ResQLink directory" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Starting ResQLink backend server..." -ForegroundColor Green
Write-Host "Server will run on http://localhost:3001" -ForegroundColor Yellow
Write-Host ""

# Start the ResQLink server in a new window
$serverProcess = Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd ResQLink\cmd\meshcomm; go run . -port 6000 -nick EMS_Main -api-port 3001 -same_string meshcomm" -PassThru

# Wait a moment for server to start
Start-Sleep -Seconds 3

# Open the HTML files in default browser
Write-Host "Opening map interface in browser..." -ForegroundColor Green
Start-Process "index.html"

# Wait a moment then open EMS dashboard
Start-Sleep -Seconds 2
Write-Host "Opening EMS dashboard in browser..." -ForegroundColor Green
Start-Process "ems_dashboard.html"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "ResQLink server is running in a separate window" -ForegroundColor Yellow
Write-Host "Two browser windows should open:" -ForegroundColor Yellow
Write-Host "  1. Map interface (index.html) - for citizens to send messages" -ForegroundColor White
Write-Host "  2. EMS Dashboard (ems_dashboard.html) - for EMS to receive all messages" -ForegroundColor White
Write-Host ""
Write-Host "To test ResQLink messaging:" -ForegroundColor Cyan
Write-Host "  1. In the MAP window: Click the 'ResQLink' button in the top bar"
Write-Host "  2. The API URL should be set to http://localhost:3001"
Write-Host "  3. Click 'Connect' to start receiving messages"
Write-Host "  4. Type a message and click 'Send'"
Write-Host ""
Write-Host "  5. In the EMS DASHBOARD window:" -ForegroundColor Cyan
Write-Host "     - Click 'Connect' (API URL should already be set)"
Write-Host "     - All messages from the map will appear here automatically"
Write-Host "     - Messages with location coordinates will show a 'View on Map' link"
Write-Host ""
Write-Host "To test with multiple nodes:" -ForegroundColor Cyan
Write-Host "  - Run start_client.bat in ResQLink folder on another computer"
Write-Host "  - Or run: cd ResQLink\cmd\meshcomm && go run . -port 6001 -nick Client -api-port 3002 -same_string meshcomm"
Write-Host ""
Write-Host "Press Ctrl+C in the server window to stop the server" -ForegroundColor Yellow
Write-Host ""

