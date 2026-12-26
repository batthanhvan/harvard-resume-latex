@echo off
setlocal
rem Build main.pdf and refresh preview.png on Windows ("build.cmd vi": Vietnamese).
rem Double-click this file, or run "build.cmd" in a terminal.
rem It runs build.ps1 without changing your PowerShell security settings.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
set "BUILD_EXIT=%ERRORLEVEL%"

echo.
set /p "CLOSE_PROMPT=Press Enter to close..."

exit /b %BUILD_EXIT%
