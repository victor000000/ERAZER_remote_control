@echo off
"%SystemRoot%\System32\conhost.exe" --headless pwsh.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Start-TradingApps.ps1" %*
exit /b %errorlevel%
