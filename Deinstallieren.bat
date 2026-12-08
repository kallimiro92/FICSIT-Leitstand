@echo off
title FacMonitoring - Deinstallation
echo [1/4] Beende laufendes FacMonitoring...
powershell -NoProfile -Command "try { Invoke-WebRequest -Method Post -Uri http://127.0.0.1:8080/api/shutdown -TimeoutSec 1 | Out-Null } catch {}"
echo [2/4] Entferne Desktop-Symbol und Autostart...
powershell -NoProfile -Command "$d=[Environment]::GetFolderPath('Desktop'); Remove-Item -Force -ErrorAction SilentlyContinue (Join-Path $d 'FacMonitoring.lnk')"
del /Q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\FacMonitoring-Autostart.lnk" 2>nul
echo [3/4] Entferne Eintrag aus Windows Installierte Apps...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\FacMonitoring" /f >nul 2>nul
echo [4/4] Loesche Programmordner (falls installiert)...
set "TARGET=%LOCALAPPDATA%\Programs\FacMonitoring"
if exist "%TARGET%\watcher.py" (
    rmdir /s /q "%TARGET%" 2>nul
)
echo [OK] FacMonitoring wurde deinstalliert!
timeout /t 2 /nobreak >nul
exit /b 0
