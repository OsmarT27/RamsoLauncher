@echo off
echo Modo diagnostico: mostra erros do launcher nesta janela.
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0RamsoLauncher.ps1"
echo.
echo Codigo de saida: %errorlevel%
pause
