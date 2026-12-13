@echo off
pwsh.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Start-SQX145-Project.ps1" %*
exit /b %errorlevel%
