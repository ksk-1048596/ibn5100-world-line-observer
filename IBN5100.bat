@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0IBN5100.ps1"
if errorlevel 1 pause