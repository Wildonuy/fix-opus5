@echo off
setlocal

set "INSTALLER=%~dp0install.ps1"
if not exist "%INSTALLER%" (
    echo Missing PowerShell installer: "%INSTALLER%" 1>&2
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%INSTALLER%" %*
exit /b %ERRORLEVEL%
