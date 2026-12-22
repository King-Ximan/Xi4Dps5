@echo off
rem Xi4Dps5: start one of Xi's PS5 game builds through KytyPS5 (Windows).
rem
rem   Run-XiRo-Game.cmd XiWorld                 game folder xi4d\games\XiWorld
rem   Run-XiRo-Game.cmd "D:\Games\GameFolder"   any folder that holds eboot.bin
rem   Run-XiRo-Game.cmd XiWorld --fullscreen    extra options go to kyty_emulator
rem   Run-XiRo-Game.cmd --list                  show the game folders and what is in them
rem
rem Exit codes: 0 game ran, 2 eboot.bin missing, 3 kyty_emulator.exe missing.
setlocal EnableExtensions
set "HERE=%~dp0"
set "EMU=%HERE%..\kyty_emulator.exe"

if "%~1"=="" goto usage
if /I "%~1"=="--list" goto usage
if /I "%~1"=="--help" goto usage

set "GAME=%~1"
if exist "%GAME%\" (set "DIR=%~f1") else (set "DIR=%HERE%games\%GAME%")
shift
set "EXTRA="
:collect
if "%~1"=="" goto run
set "EXTRA=%EXTRA% %1"
shift
goto collect

:run
if not exist "%DIR%\eboot.bin" (
  echo Xi4Dps5: no eboot.bin in %DIR%
  echo Copy the game's PS5 build there first ^(see PUT-EBOOT-HERE.txt in that folder^).
  exit /b 2
)
if not exist "%DIR%\sce_sys\param.json" echo Xi4Dps5: note: sce_sys\param.json is missing; the game will start without a title or system software version.
if not exist "%EMU%" (
  echo Xi4Dps5: kyty_emulator.exe not found next to the xi4d folder
  exit /b 3
)
echo Xi4Dps5: starting %DIR%
"%EMU%" --game "%DIR%"%EXTRA%
exit /b %ERRORLEVEL%

:usage
echo Usage: Run-XiRo-Game.cmd ^<XiWorld^|Lantern^|Redline^|Sentinel^|game folder^> [kyty_emulator options]
echo Game folders in %HERE%games:
for /D %%G in ("%HERE%games\*") do (
  if exist "%%G\eboot.bin" (echo   %%~nxG: ready ^(eboot.bin found^)) else (echo   %%~nxG: waiting for eboot.bin)
)
if "%~1"=="" exit /b 1
exit /b 0
