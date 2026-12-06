@echo off
chcp 65001 >nul
title FitLog - Front + Backend
cd /d "C:\Users\Felipe\fitlogwebapp"

echo ========================================
echo   FitLog - Iniciando Front + Backend
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Node.js nao encontrado no PATH.
    echo Instale em https://nodejs.org ou use o WSL.
    pause
    exit /b 1
)

echo Iniciando servidor em https://localhost:8443 (versao atualizada)
echo (para parar, feche esta janela ou pressione Ctrl+C)
echo.

start "" "https://localhost:8443"
start "" "https://localhost:8443/recovery.html"

node server.js --open

pause
