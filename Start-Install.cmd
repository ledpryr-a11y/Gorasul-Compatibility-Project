@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\Prepare-InstallSource.ps1" -LaunchInstaller
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" echo Setup helper reported an error. See the output above.
pause
exit /b %RESULT%
