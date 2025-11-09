@echo off
echo ========================================
echo Starting EvacQ8 with ResQLink Integration
echo ========================================
echo.

REM Check if Go is installed
where go >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Go is not installed or not in PATH
    echo Please install Go from https://golang.org/dl/
    pause
    exit /b 1
)

REM Check if ResQLink directory exists
if not exist "ResQLink" (
    echo ERROR: ResQLink directory not found
    pause
    exit /b 1
)

REM Change to ResQLink directory
cd ResQLink

REM Check if go.mod exists
if not exist "go.mod" (
    echo ERROR: go.mod not found in ResQLink directory
    pause
    exit /b 1
)

echo Starting ResQLink backend server...
echo Server will run on http://localhost:3001
echo.
echo Press Ctrl+C to stop the server
echo.

REM Start the ResQLink server in a new window
start "ResQLink Server" cmd /k "cd cmd\meshcomm && go run . -port 6000 -nick EMS_Main -api-port 3001 -same_string meshcomm"

REM Wait a moment for server to start
timeout /t 3 /nobreak >nul

REM Go back to root directory
cd ..

REM Open the HTML files in default browser
echo Opening map interface in browser...
start index.html

REM Wait a moment then open EMS dashboard
timeout /t 2 /nobreak >nul
echo Opening EMS dashboard in browser...
start ems_dashboard.html

echo.
echo ========================================
echo Setup complete!
echo ========================================
echo.
echo ResQLink server is running in a separate window
echo Two browser windows should open:
echo   1. Map interface (index.html) - for citizens to send messages
echo   2. EMS Dashboard (ems_dashboard.html) - for EMS to receive all messages
echo.
echo To test ResQLink messaging:
echo 1. In the MAP window: Click the "ResQLink" button in the top bar
echo 2. The API URL should be set to http://localhost:3001
echo 3. Click "Connect" to start receiving messages
echo 4. Type a message and click "Send"
echo.
echo 5. In the EMS DASHBOARD window:
echo    - Click "Connect" (API URL should already be set)
echo    - All messages from the map will appear here automatically
echo    - Messages with location coordinates will show a "View on Map" link
echo.
echo To test with multiple nodes:
echo - Run start_client.bat in ResQLink folder on another computer
echo - Or run: cd ResQLink\cmd\meshcomm && go run . -port 6001 -nick Client -api-port 3002 -same_string meshcomm
echo.
pause

