@echo off
"%SystemRoot%\System32\conhost.exe" --headless pwsh.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Control-SQX.ps1" %*
exit /b %errorlevel%
