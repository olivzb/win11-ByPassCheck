@echo off
REM -- Batch file to add BypassTPMCheck and other bypass registry entries --
REM -- Run this script as Administrator --

REM Create the LabConfig key if it doesn't exist
REG ADD "HKLM\SYSTEM\Setup\LabConfig" /v BypassTPMCheck /t REG_DWORD /d 1 /f
REG ADD "HKLM\SYSTEM\Setup\LabConfig" /v BypassSecureBootCheck /t REG_DWORD /d 1 /f
REG ADD "HKLM\SYSTEM\Setup\LabConfig" /v BypassRAMCheck /t REG_DWORD /d 1 /f
REG ADD "HKLM\SYSTEM\Setup\LabConfig" /v BypassCPUCheck /t REG_DWORD /d 1 /f

echo.
echo Registry entries added successfully to bypass Windows 11 checks.
echo You can now proceed with the Windows 11 installation.
echo.
pause
