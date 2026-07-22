@echo off
setlocal
cd /d "%~dp0"

call npm.cmd run build
if errorlevel 1 (
  echo.
  echo Preview build failed. Please keep this window open and share the message above.
  pause
  exit /b 1
)

start "LinkFlow local preview" cmd /k "cd /d \"%~dp0\" && npm.cmd run preview -- --host 127.0.0.1 --port 4173 --strictPort"
timeout /t 2 /nobreak >nul
start "" "http://localhost:4173/"
