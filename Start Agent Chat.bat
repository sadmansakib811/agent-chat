@echo off
rem Double-click this file on Windows to start Agent Chat and open it in your browser.
title Agent Chat
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo   Agent Chat needs Node.js, a free program, and it is not installed yet.
  echo.
  echo   1. A web page opens now. Install the version marked LTS.
  echo   2. Then double-click "Start Agent Chat" again.
  echo.
  start "" "https://nodejs.org/en/download"
  pause
  exit /b 1
)

node server.js --open
echo.
echo Agent Chat has stopped.
pause
