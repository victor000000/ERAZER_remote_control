@echo off
pwsh.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Start-TradingApps.ps1" %*
exit /b %errorlevel%
