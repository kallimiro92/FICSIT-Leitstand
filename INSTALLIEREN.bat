@echo off
title FacMonitoring v1.0 - Setup Starter
cd /d "%~dp0"
if not exist "installer.py" goto :NO_EXTRACT
set "PYCMD="
python --version >nul 2>nul
if not errorlevel 1 set "PYCMD=python"
if "%PYCMD%"=="" (
    py -3 --version >nul 2>nul
    if not errorlevel 1 set "PYCMD=py -3"
)
if "%PYCMD%"=="" goto :NO_PYTHON
echo Starte FacMonitoring Setup-Assistent (v1.0)...
%PYCMD% "installer.py"
if errorlevel 1 goto :RUN_ERROR
exit /b 0
:NO_EXTRACT
echo [HINWEIS] Bitte die ZIP-Datei zuerst ENTPACKEN!
pause
exit /b 1
:NO_PYTHON
echo [FEHLER] Python 3 wurde nicht gefunden! Bitte von https://www.python.org/downloads/ installieren.
pause
exit /b 1
:RUN_ERROR
echo [FEHLER] Setup-Assistent wurde mit einem Fehler beendet.
pause
exit /b 1
