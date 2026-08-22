@echo off
setlocal enabledelayedexpansion
title Video to GIF (gifski)

REM ============================================================
REM  Video to GIF  -  drag a video onto this icon
REM  Portable edition: everything it needs is in the tools folder
REM  next to this file. Nothing to install.
REM  Powered by ffmpeg (frames) + gifski (high quality GIF)
REM ============================================================

REM --- Settings you can tweak ---
set "FPS=15"
set "WIDTH=640"

REM --- Locate the bundled tools (own folder first, then PATH) ---
REM  NOTE: always use !HERE! (not %HERE%) so folder names with
REM  brackets in them, like "New folder (2)", don't break this.
set "HERE=%~dp0"
set "GIFSKI="
if exist "!HERE!tools\gifski.exe" set "GIFSKI=!HERE!tools\gifski.exe"
if not defined GIFSKI where gifski >nul 2>&1 && set "GIFSKI=gifski"
if not defined GIFSKI if exist "C:\Program Files\Gifski\win\gifski.exe" set "GIFSKI=C:\Program Files\Gifski\win\gifski.exe"
if not defined GIFSKI (
  echo ERROR: Could not find gifski.exe
  echo Expected it here: !HERE!tools\gifski.exe
  echo Make sure you UNZIPPED the whole folder, not just this .bat file.
  pause
  exit /b 1
)

set "FFMPEG="
if exist "!HERE!tools\ffmpeg.exe" set "FFMPEG=!HERE!tools\ffmpeg.exe"
if not defined FFMPEG where ffmpeg >nul 2>&1 && set "FFMPEG=ffmpeg"
if not defined FFMPEG (
  echo ERROR: Could not find ffmpeg.exe
  echo Expected it here: !HERE!tools\ffmpeg.exe
  echo Make sure you UNZIPPED the whole folder, not just this .bat file.
  pause
  exit /b 1
)

if "%~1"=="" (
  echo.
  echo   Drag one or more video files onto this icon to turn them into GIFs.
  echo   The .gif is saved next to the original video.
  echo.
  pause
  exit /b
)

:loop
if "%~1"=="" goto done
set "IN=%~1"
set "OUT=%~dpn1.gif"
set "WORK=%TEMP%\gifski_%RANDOM%%RANDOM%"
mkdir "!WORK!"
echo.
echo === Converting: %~nx1 ===
echo Extracting frames...
"!FFMPEG!" -i "!IN!" -vf "fps=!FPS!,scale='min(!WIDTH!,iw)':-2:flags=lanczos" "!WORK!\frame%%05d.png" -hide_banner -loglevel error
if not exist "!WORK!\frame00001.png" (
  echo.
  echo ERROR: ffmpeg could not read that file - is it really a video?
  rd /s /q "!WORK!"
  pause
  exit /b 1
)
echo Building GIF...
"!GIFSKI!" -o "!OUT!" -r !FPS! "!WORK!\frame*.png"
rd /s /q "!WORK!"
echo Saved: !OUT!
shift
goto loop

:done
echo.
echo All done!
pause
