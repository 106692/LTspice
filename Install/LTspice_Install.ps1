If (!(Test-Path -Path "C:\ITD\Logs")) {
    New-Item -Path "C:\ITD\Logs" -ItemType Directory -Force
}

$AppName = "LTspice"
$AppVersion = "26_0_1"
$AppFullName = $AppName + "_" + $AppVersion
$InstallLog = "C:\ITD\Logs\" + $AppFullName + "_script_install.log"
$MSIInstallLog = "C:\ITD\Logs\" + $AppFullName + "_msi.log"

$ScriptPath = $PSScriptRoot
if (-not $ScriptPath) { $ScriptPath = $PWD.Path }
$ParentPath = Split-Path -Path $ScriptPath -Parent
$MSI = Join-Path -Path $ParentPath -ChildPath "LTspice64.msi"
$ProductCode = "{B19C1C84-84DE-4FC1-8D78-9559FF7C3F81}"
$Arguments = @(
    "/i"
    "`"$MSI`""
    "/quiet"
    "/norestart"
    "IAgree=Yes"
    "AI_INSTALLPERUSER=0"
    "ALLUSERS=1"
    "/L*v `"$MSIInstallLog`""
)

Start-Transcript -Path $InstallLog -Append -NoClobber
Write-Host "$(Get-Date) * Starting install of $AppFullName (MSI) *"
Write-Host "$(Get-Date) * Product Code: $ProductCode *"

$Install = (Start-Process "msiexec.exe" -Wait -ArgumentList $Arguments -PassThru)

If ($Install.ExitCode -ne 0) {
    Write-Host "$(Get-Date) $AppFullName install failed. Exit Code: $($Install.ExitCode)"
}
Else {
    Write-Host "$(Get-Date) $AppFullName install succeeded. Exit Code: $($Install.ExitCode)"
    $publicDesktop = [Environment]::GetFolderPath("CommonDesktopDirectory")
    $shortcutPath = Join-Path $publicDesktop "LTspice*.lnk"
    if (Test-Path $shortcutPath) {
        Remove-Item -Path $shortcutPath -Force
        Write-Host "Removed desktop shortcut: $shortcutPath"
    } else {
        Write-Host "Shortcut not found for $shortcutPath"
    }
}
Stop-Transcript
$Host.SetShouldExit($Install.ExitCode)
EXIT $Install.ExitCode
