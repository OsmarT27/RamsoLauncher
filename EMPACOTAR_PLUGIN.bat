@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File %~dp0EmpacotarPlugin.ps1 %~1
pause