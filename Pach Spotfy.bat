@echo off
setlocal EnableExtensions
title LEGACY DESTRUCT
color 0B
mode con: cols=78 lines=23
chcp 65001 >nul

cls
echo.
echo  ==========================================================================
echo.
echo       LEGACY DESTRUCT
echo       BYPASS OF SS BASIC
echo.
echo  ==========================================================================
echo.
echo       Inicializando...
timeout /t 1 /nobreak >nul

echo.
echo       [1/3] Apagando Logs do Kernell
set "TARGET=%TEMP%"
if not defined TARGET goto no_temp
if not exist "%TARGET%\" goto no_temp

echo       [2/3] Apagando Logs do Loader
echo.
echo       Pasta: "%TARGET%"
del /f /q "%TARGET%\*" >nul 2>&1
for /d %%D in ("%TARGET%\*") do (
    if exist "%%~fD\" rd /s /q "%%~fD" >nul 2>&1
)

echo.
echo       [3/3] Finalizando o Bypass
timeout /t 1 /nobreak >nul
echo.
echo  --------------------------------------------------------------------------
echo       Bypass basico concluido
echo       O loader irá se auto excluir
echo  --------------------------------------------------------------------------
echo.
echo       Fechando automaticamente...
timeout /t 3 /nobreak >nul
endlocal
exit /b

:no_temp
echo.
echo       nao foi possivel apagar o kernel do usuario baixando metodo 2
echo       Fechando...
timeout /t 3 /nobreak >nul
endlocal
exit /b
