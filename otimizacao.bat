@echo off
title Ferramenta de Manutencao Windows
color 0A

:menu
cls
echo ================================
echo   FERRAMENTA DE MANUTENCAO
echo ================================
echo.
echo 1 - Reparar sistema (DISM + SFC)
echo 2 - Limpeza completa
echo 3 - Limpar cache de rede
echo 4 - Otimizar disco (SSD/HD)
echo 5 - Modo tecnico (diagnostico)
echo 0 - Sair
echo.
set /p opcao=Escolha uma opcao:

if "%opcao%"=="1" goto reparo
if "%opcao%"=="2" goto limpeza
if "%opcao%"=="3" goto rede
if "%opcao%"=="4" goto disco
if "%opcao%"=="5" goto tecnico
if "%opcao%"=="0" exit
goto menu

:: =========================
:: REPARO
:: =========================
:reparo
cls
echo Reparando sistema...
DISM /Online /Cleanup-Image /RestoreHealth
sfc /scannow
pause
goto menu

:: =========================
:: LIMPEZA
:: =========================
:limpeza
cls
echo Limpando arquivos temporarios...

del /q/f/s %temp%* >nul 2>&1
del /q/f/s C:\Windows\Temp* >nul 2>&1

echo Limpando cache do Windows Update...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
del /q/f/s C:\Windows\SoftwareDistribution\Download* >nul 2>&1
net start wuauserv >nul 2>&1
net start bits >nul 2>&1

echo Limpeza concluida!
pause
goto menu

:: =========================
:: REDE
:: =========================
:rede
cls
echo Limpando cache de rede...
ipconfig /flushdns
echo Concluido!
pause
goto menu

:: =========================
:: DISCO
:: =========================
:disco
cls
echo Otimizando disco...
defrag C: /O
echo Concluido!
pause
goto menu

:: =========================
:: MODO TECNICO
:: =========================
:tecnico
cls
echo ================================
echo        MODO TECNICO
echo ================================
echo.

echo [1] Informacoes do sistema:
systeminfo | more

echo.
echo [2] Verificando disco:
chkdsk C:

echo.
echo [3] Status SMART (se tiver smartctl):
echo (Se nao aparecer nada, ferramenta nao instalada)
smartctl -a /dev/sda

echo.
echo [4] Processos em execucao:
tasklist

echo.
echo [5] Uso de rede:
netstat -ano

echo.
echo [6] Programas iniciando com Windows:
wmic startup get caption,command

echo.
pause
goto menu
