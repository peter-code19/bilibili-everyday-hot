@echo off
cd /d "%~dp0"

echo ========================================
echo   Bilibili Hot Ranking v1.0
echo ========================================
echo.
echo [*] Fetching latest ranking data...
bilibili-hot.exe

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Fetch failed. Please check your internet connection.
    echo.
    pause
    exit /b 1
)

echo.
echo [*] Opening report...
start "" "%~dp0output\latest.html"

echo Done! If the browser didn't open, manually open:
echo   %~dp0output\latest.html
echo.
pause
