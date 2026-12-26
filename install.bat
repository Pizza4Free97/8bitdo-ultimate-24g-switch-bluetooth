@echo off
title 8BitDo Ultimate 2.4G - Switch Bluetooth
if not exist "%~dp0install.ps1" goto missing
if not exist "%~dp0patch_v204.json" goto missing
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1"
echo.
pause
exit /b

:missing
echo Extract the whole ZIP first, then open install.bat from the extracted folder.
echo Estrai prima tutto lo ZIP, poi apri install.bat dalla cartella estratta.
echo.
pause
