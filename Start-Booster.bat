@echo off
title CFX Booster Launcher
:: Relaunch as Administrator if not already
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
:: Launch the GUI (must be in the same folder as this .bat)
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0FiveM-RedM-Booster.ps1"
exit /b
