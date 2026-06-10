$AppName = "LTspice"
$AppVersion = "26_0_1"
$AppFullName = $AppName + "_" + $AppVersion
$UninstallLog = "C:\ITD\Logs\" + $AppFullName + "_script_uninstall.log"
$MSIUninstallLog = "C:\ITD\Logs\" + $AppFullName + "_uninst_msi.log"

$ProductCode = "{B19C1C84-84DE-4FC1-8D78-9559FF7C3F81}"
$Arguments = @("/x", "`"$ProductCode`"", "/quiet", "/norestart", "/L*v `"$MSIUninstallLog`"")

Start-Transcript -Path $UninstallLog -Append -NoClobber
Write-Host "$(Get-Date) * Starting uninstall of $AppFullName (MSI) *"
Write-Host "$(Get-Date) * Product Code: $ProductCode *"

$Uninstall = (Start-Process "msiexec.exe" -Wait -ArgumentList $Arguments -PassThru)
If ($Uninstall.ExitCode -ne 0) {
    Write-Host "$(Get-Date) $AppFullName uninstall failed. Exit Code: $($Uninstall.ExitCode)"
}
Else {
    Write-Host "$(Get-Date) $AppFullName uninstall succeeded. Exit Code: $($Uninstall.ExitCode)"
}
Stop-Transcript
$Host.SetShouldExit($Uninstall.ExitCode)
EXIT $Uninstall.ExitCode
