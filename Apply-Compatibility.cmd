@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Apply-Compatibility.ps1" -Interactive
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" echo Compatibility setup stopped. See the output and backup folders above.
pause
exit /b %RESULT%
