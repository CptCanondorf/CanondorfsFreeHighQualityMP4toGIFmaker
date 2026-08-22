@echo off
setlocal enabledelayedexpansion
title Video to GIF - HIGH QUALITY (gifski)

REM ============================================================
REM  Video to GIF - HIGH QUALITY  -  drag a video onto this icon
REM  Smoother + sharper than the standard tool, but MUCH bigger
REM  files. Best for short clips (a few seconds).
REM  Portable edition: everything it needs is in the tools folder
REM  next to this file. Nothing to install.
REM  Powered by ffmpeg (frames) + gifski (high quality GIF)
REM ============================================================

REM --- Settings you can tweak ---
set "FPS=30"
set "WIDTH=1000"
set "QUALITY=100"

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
  echo   HIGH QUALITY converter - drag one or more video files onto this icon.
  echo   Note: HQ GIFs can be very large. Use short clips.
  echo.
  pause
  exit /b
)

:loop
if "%~1"=="" goto done
set "IN=%~1"
set "OUT=%~dpn1 HQ.gif"
set "WORK=%TEMP%\gifski_%RANDOM%%RANDOM%"
mkdir "!WORK!"
echo.
echo === Converting (HQ): %~nx1 ===
echo Extracting frames...
"!FFMPEG!" -i "!IN!" -vf "fps=!FPS!,scale='min(!WIDTH!,iw)':-2:flags=lanczos" "!WORK!\frame%%05d.png" -hide_banner -loglevel error
if not exist "!WORK!\frame00001.png" (
  echo.
  echo ERROR: ffmpeg could not read that file - is it really a video?
  rd /s /q "!WORK!"
  pause
  exit /b 1
)
echo Building GIF (this is slower at high quality)...
"!GIFSKI!" -o "!OUT!" -r !FPS! -Q !QUALITY! --extra "!WORK!\frame*.png"
rd /s /q "!WORK!"
echo Saved: !OUT!
shift
goto loop

:done
echo.
echo All done!
pause
