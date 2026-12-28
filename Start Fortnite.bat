@echo off
setlocal
title Fortnite Launcher

rem ===== Settings =====
set "CLOSE_SCRIPT=F:\Tweaks\Close Epic Games Launcher.bat"
rem Seconds to wait after the Fortnite process appears
set "DELAY=50"
rem Maximum checks for Fortnite (every 5 seconds, 360 = about 30 minutes)
set "MAX_CHECKS=360"
rem ====================

if not exist "%CLOSE_SCRIPT%" (
    echo ERROR: Could not find "%CLOSE_SCRIPT%"
    pause
    exit /b 1
)

echo Starting Fortnite...
start "" "com.epicgames.launcher://apps/fn%%3A4fe75bbc5a674f4f9b356b5c90567da5%%3AFortnite?action=launch&silent=true"

echo Waiting for Fortnite to open...
set /a CHECKS=0

:wait
tasklist /FI "IMAGENAME eq FortniteClient-Win64-Shipping.exe" /FO CSV /NH 2>nul | find /I "FortniteClient-Win64-Shipping.exe" >nul
if not errorlevel 1 goto found
set /a CHECKS+=1
if %CHECKS% geq %MAX_CHECKS% (
    echo Fortnite did not start. The Epic Games Launcher was left open.
    pause
    exit /b 1
)
timeout /t 5 /nobreak >nul
goto wait

:found
echo Fortnite detected. Closing the Epic Games Launcher in %DELAY% seconds...
timeout /t %DELAY% /nobreak >nul

tasklist /FI "IMAGENAME eq FortniteClient-Win64-Shipping.exe" /FO CSV /NH 2>nul | find /I "FortniteClient-Win64-Shipping.exe" >nul
if errorlevel 1 (
    echo Fortnite is no longer running. The Epic Games Launcher was left open.
    pause
    exit /b 1
)

cmd /c ""%CLOSE_SCRIPT%""
exit /b
