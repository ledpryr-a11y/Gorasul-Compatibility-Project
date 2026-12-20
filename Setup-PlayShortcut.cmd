@echo off
setlocal
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0scripts\Setup-PlayShortcut.ps1"
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" echo Shortcut setup stopped. See the output above.
pause
exit /b %RESULT%
