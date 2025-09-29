@echo off
setlocal

:: Define target path and shortcut name
set "TARGET=\\host.lan\Data"
set "SHORTCUT_NAME=SharedFolder.lnk"
set "DESKTOP=%USERPROFILE%\Desktop"

:: Create shortcut using PowerShell
powershell -NoLogo -NoProfile -Command ^
  "$WshShell = New-Object -ComObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%DESKTOP%\%SHORTCUT_NAME%'); $Shortcut.TargetPath = '%TARGET%'; $Shortcut.WorkingDirectory = '%TARGET%'; $Shortcut.IconLocation = 'shell32.dll,1'; $Shortcut.Save()"

echo Shortcut created on Desktop: %TARGET%