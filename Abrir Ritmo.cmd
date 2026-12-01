@echo off
setlocal
cd /d "%~dp0"

where node.exe >nul 2>&1
if errorlevel 1 (
    echo Instale o Node.js 22.12 ou superior e abra este arquivo novamente.
    goto :erro
)

node.exe -e "const [major, minor] = process.versions.node.split('.').map(Number); process.exit(major > 22 || (major === 22 && minor >= 12) ? 0 : 1)"
if errorlevel 1 (
    echo O Ritmo precisa do Node.js 22.12 ou superior.
    goto :erro
)

where npm.cmd >nul 2>&1
if errorlevel 1 (
    echo O npm precisa estar disponivel no PATH. Verifique a instalacao do Node.js.
    goto :erro
)

if not exist "node_modules\.bin\vite.cmd" (
    echo Instalando as dependencias do Ritmo...
    call npm.cmd ci --no-audit --no-fund
    if errorlevel 1 goto :erro
)

echo Mantenha esta janela aberta enquanto estiver usando o Ritmo.
call npm.cmd run dev -- --host localhost --port 5173 --strictPort --open
if errorlevel 1 goto :erro
exit /b 0

:erro
echo.
echo O Ritmo nao iniciou. Confira a mensagem acima.
pause
exit /b 1
