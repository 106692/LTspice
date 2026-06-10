$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

$scriptRoot = $PSScriptRoot
if (-not $scriptRoot) { $scriptRoot = $PWD.Path }

$psexecPath = Join-Path $scriptRoot "PsExec.exe"
if (-not (Test-Path -Path $psexecPath -PathType Leaf)) { $psexecPath = "PsExec.exe" }

$uninstallScript = Join-Path $scriptRoot "LTspice_Uninstall.ps1"

$batchContent = @"
@echo off
cd /d `"$scriptRoot`"
echo Step 1: Running PsExec.exe...
`"$psexecPath`"
echo.
echo Step 2: Waiting for PsExec to complete...
timeout /t 2 >nul
echo Step 3: Opening SYSTEM cmd and running PowerShell...
`"$psexecPath`" -s -i cmd.exe /k "powershell.exe -ExecutionPolicy Bypass -File `"$uninstallScript`""
echo.
echo Step 4: Close the SYSTEM window when uninstall is complete.
pause
"@

$batchPath = Join-Path $scriptRoot "PsExec_Sequence_Uninstall.bat"
$batchContent | Out-File -FilePath $batchPath -Encoding ASCII -Force

if ($isAdmin) {
    Start-Process -FilePath "cmd.exe" -ArgumentList "/k `"$batchPath`"" | Out-Null
} else {
    Start-Process -FilePath "cmd.exe" -Verb RunAs -ArgumentList "/k `"$batchPath`"" | Out-Null
}
