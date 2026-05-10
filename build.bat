@echo off
setlocal EnableExtensions
cd /d "%~dp0"

if not defined IRVINE set "IRVINE=C:\Irvine"

if not exist "%IRVINE%\Irvine32.inc" (
  echo Irvine32.inc not found in "%IRVINE%"
  echo.
  echo 1. Download the Irvine32 library from: https://www.assemblylanguage.com/book/
  echo    ^(Kip Irvine - Assembly Language for x86 Processors^)
  echo 2. Extract so Irvine32.inc and Irvine32.lib are in that folder.
  echo 3. Run:  set IRVINE=C:\path\to\irvine   then build.bat
  echo    Or set IRVINE permanently in System Environment Variables.
  exit /b 1
)

if not exist "%IRVINE%\Irvine32.lib" (
  echo Irvine32.lib not found in "%IRVINE%"
  exit /b 1
)

set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" (
  echo vswhere.exe not found. Install "Visual Studio" or "Build Tools for Visual Studio"
  echo with the "Desktop development with C++" workload ^(includes MASM^).
  exit /b 1
)

for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -property installationPath`) do set "VSPATH=%%i"
if not defined VSPATH (
  echo No Visual Studio installation found.
  exit /b 1
)

set "VCVARS=%VSPATH%\VC\Auxiliary\Build\vcvars32.bat"
if not exist "%VCVARS%" (
  echo Not found: %VCVARS%
  exit /b 1
)

call "%VCVARS%" || exit /b 1

set "INCLUDE=%IRVINE%;%INCLUDE%"
set "LIB=%IRVINE%;%LIB%"

where ml >nul 2>&1
if errorlevel 1 (
  echo ml.exe not found after vcvars32. Add MSVC toolset ^(x86/x64^) in Visual Studio Installer.
  exit /b 1
)

echo Assembling...
ml /c /coff /Flproject.lst project.asm || exit /b 1

echo Linking...
link /SUBSYSTEM:CONSOLE project.obj Irvine32.lib kernel32.lib user32.lib Winmm.lib || exit /b 1

echo.
echo Built: %CD%\project.exe
exit /b 0
