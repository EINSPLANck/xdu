@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0support\scripts\build.ps1" %*
if errorlevel 1 (
  echo Build failed. Check the messages above.
  pause
  exit /b 1
)
echo Done.
pause
