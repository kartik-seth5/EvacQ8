@echo off
echo ========================================
echo Testing ResQLink Backend
echo ========================================
echo.

REM Check if Go is installed
where go >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Go is not installed or not in PATH
    pause
    exit /b 1
)

cd ResQLink\cmd\meshcomm

echo Starting ResQLink server on http://localhost:3001
echo.
echo Testing endpoints:
echo   GET  http://localhost:3001/api/messages
echo   POST http://localhost:3001/api/send
echo.
echo Press Ctrl+C to stop
echo.

go run . -port 6000 -nick TestNode -api-port 3001 -same_string meshcomm

