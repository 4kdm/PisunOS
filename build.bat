@echo off
REM Double-click this to build the PisunOS ISO.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1"
echo.
pause
