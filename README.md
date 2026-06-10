# LTspice
Windows Packaging script for LTspice
LTspice Installation Package
This repository contains the scripts and support files used to install and uninstall LTspice 26.0.1 on Windows.

Package location
The LTspice installation package should be stored outside GitHub and downloaded locally before running the scripts.

The MSI package is stored here:

\\files.feit.uts.edu.au\apps\LTSpice
Before running the install or uninstall scripts, copy LTspice64.msi back into the Install folder so the scripts can find it.

The package includes:

- LTspice64.msi
- PsExec.exe
- install and uninstall PowerShell scripts
- helper batch files for PsExec launch
What it does
Install\LTspice_Install.ps1 installs LTspice silently with msiexec
Uninstall\LTspice_Uninstall.ps1 removes LTspice using the MSI product code
Run_Cmd_Admin_Then_PsExec_Install.ps1 starts the install flow with administrator privileges if needed
Run_Cmd_Admin_Then_PsExec_Uninstall.ps1 starts the uninstall flow with administrator privileges if needed

Installation
- Copy LTspice64.msi from \\files.feit.uts.edu.au\apps\LTSpice into the local Install folder.
- Place the LTspice package files and scripts in the same working folder structure.
- Run Install\Run_Cmd_Admin_Then_PsExec_Install.ps1.
- Follow the prompts and wait for the installation to complete.
Install logs are written to C:\ITD\Logs.

Uninstallation
Run Uninstall\Run_Cmd_Admin_Then_PsExec_Uninstall.ps1.
Follow the prompts and wait for the uninstall to complete.
Uninstall logs are written to C:\ITD\Logs.
Notes
The package is designed for silent deployment.
The install script removes the desktop shortcut after a successful install.
The MSI product code used by the scripts is B19C1C84-84DE-4FC1-8D78-9559FF7C3F81.
The default install path is C:\Program Files\ADI\LTspice\.
Package information
Application: LTspice
Version: 26.0.1
Architecture: x64
Vendor: Analog Devices Inc.
