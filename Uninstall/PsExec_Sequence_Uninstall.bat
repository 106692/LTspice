@echo off
cd /d "C:\Users\106692\Documents\trae_projects\fst\LTspice\LTspice\Uninstall"
echo Step 1: Running PsExec.exe...
"PsExec.exe"
echo.
echo Step 2: Waiting for PsExec to complete...
timeout /t 2 >nul
echo Step 3: Opening SYSTEM cmd and running PowerShell...
"PsExec.exe" -s -i cmd.exe /k "powershell.exe -ExecutionPolicy Bypass -File "C:\Users\106692\Documents\trae_projects\fst\LTspice\LTspice\Uninstall\LTspice_Uninstall.ps1""
echo.
echo Step 4: Close the SYSTEM window when uninstall is complete.
pause
