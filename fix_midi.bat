@echo off
:: Batch script to elevate and run the MIDI fix PowerShell script
set "PS1_PATH=%~dp0fix_midi.ps1"

:: Check for Administrator privileges
net session >nul 2>&1
if %errorLevel% == 0 (
    goto :RunScript
) else (
    goto :Elevate
)

:Elevate
echo Requesting Administrator privileges...
powershell -Command "Start-Process '%~f0' -Verb RunAs"
exit /b

:RunScript
echo Running MIDI Fixer...
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1_PATH%"
echo.
echo If the window closed too quickly, check for errors above.
pause
