@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Configure-Graphics.ps1" -Interactive
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" echo Graphics setup stopped. See the output above.
pause
exit /b %RESULT%
