' Compatibility launcher; requires the complete repository or maintained bundle.
Option Explicit
Dim sh, fso, scriptPath, powerShellPath, consoleHostPath
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
scriptPath = fso.BuildPath(fso.GetParentFolderName(WScript.ScriptFullName), "Sync-ProxyWithNetwork.ps1")
powerShellPath = sh.ExpandEnvironmentStrings("%ProgramFiles%\PowerShell\7\pwsh.exe")
consoleHostPath = sh.ExpandEnvironmentStrings("%SystemRoot%\System32\conhost.exe")
sh.Run """" & consoleHostPath & """ --headless """ & powerShellPath & """ -NoProfile -NonInteractive -ExecutionPolicy Bypass -File """ & scriptPath & """ -Watch -SkipMT5", 0, False
