@echo off
title AWAY SA TAMBAY - Barangay Legends Installer & Launcher
set "GAME_HTML=%~dp0index.html"
set "GAME_URL=file:///%GAME_HTML:\=/%"

echo ============================================================
echo   AWAY SA TAMBAY: Barangay Legends (MADE BY LEONILO R.GALO)
echo ============================================================
echo Launching Standalone Game Window...

if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
  start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="%GAME_URL%" --start-maximized
  exit /b
)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
  start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" --app="%GAME_URL%" --start-maximized
  exit /b
)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
  start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="%GAME_URL%" --start-maximized
  exit /b
)
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (
  start "" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" --app="%GAME_URL%" --start-maximized
  exit /b
)
start "" "%GAME_HTML%"
