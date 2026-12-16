@echo off
rem Kerosene - build EZKerosene.asi with MSVC.
rem
rem   Double-click this file. That's it.
rem
rem You need Visual Studio 2022 or newer (Community is free) or the Build Tools, with the
rem "Desktop development with C++" workload. The ViceHook SDK ships in sdk\vicehook, so nothing
rem else has to be downloaded. To build against a different ViceHook SDK, set VICEHOOK_SDK to the
rem folder that contains inc\natives.h (and optionally ViceHook.lib).
rem
rem   build.bat lab   a developer build with the lab in it (src\lab.cpp: lab.run commands, screenshots, key presses).
rem                   Never ship it: release.bat always builds without the lab and refuses a EZKerosene.asi that has it.
rem                   build_lab.cmd does the same with a double-click. Only this argument turns it on, never a variable.
setlocal EnableExtensions
cd /d "%~dp0"

set "LAB_FLAG="
if /i "%~1"=="lab" set "LAB_FLAG=/DKEROSENE_LAB"

rem A double-clicked .bat is launched with cmd /c, which closes the window the moment we exit.
echo %CMDCMDLINE% | findstr /I /C:"/c " >nul && set "PAUSE_AT_END=1"

if "%VICEHOOK_SDK%"=="" set "VICEHOOK_SDK=%~dp0sdk\vicehook"

rem ---- 1. The compiler -------------------------------------------------------------------------
where cl >nul 2>&1
if not errorlevel 1 goto have_cl
set "VCVARS="
rem vswhere finds any Visual Studio 2017 or newer, including the Build Tools. Delayed expansion
rem (!VSWHERE!) keeps the "Program Files (x86)" path from breaking the command line.
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" goto no_vswhere
setlocal EnableDelayedExpansion
for /f "usebackq delims=" %%I in (`""!VSWHERE!" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath"`) do if exist "%%I\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=%%I\VC\Auxiliary\Build\vcvars64.bat"
endlocal & set "VCVARS=%VCVARS%"
:no_vswhere
if not defined VCVARS for %%E in (Community Professional Enterprise BuildTools) do (
  if exist "%ProgramFiles%\Microsoft Visual Studio\2022\%%E\VC\Auxiliary\Build\vcvars64.bat" set "VCVARS=%ProgramFiles%\Microsoft Visual Studio\2022\%%E\VC\Auxiliary\Build\vcvars64.bat"
)
if not defined VCVARS (
  echo Visual Studio's C++ compiler was not found.
  echo.
  echo Install Visual Studio Community ^(free^) from https://visualstudio.microsoft.com
  echo and tick "Desktop development with C++", then run this again.
  goto fail
)
echo Loading the Visual Studio x64 compiler...
call "%VCVARS%" >nul
where cl >nul 2>&1
if errorlevel 1 (
  echo The Visual Studio tools loaded, but cl.exe is still not available.
  goto fail
)
:have_cl

rem ---- 2. The ViceHook SDK ---------------------------------------------------------------------
if not exist "%VICEHOOK_SDK%\inc\natives.h" (
  echo Can't find the ViceHook SDK.
  echo.
  echo Looked for:
  echo   %VICEHOOK_SDK%\inc\natives.h
  echo.
  echo The SDK ships with Kerosene in sdk\vicehook. If you set VICEHOOK_SDK yourself, point it at
  echo the folder that contains inc\natives.h, then run this again.
  goto fail
)
if not exist build mkdir build

rem ViceHook.lib: use the SDK's own if it has one, otherwise make it from the export list.
set "VHLIBDIR="
if exist "%VICEHOOK_SDK%\ViceHook.lib" set "VHLIBDIR=%VICEHOOK_SDK%"
if exist "%VICEHOOK_SDK%\lib\ViceHook.lib" set "VHLIBDIR=%VICEHOOK_SDK%\lib"
if defined VHLIBDIR goto have_lib
if not exist "%VICEHOOK_SDK%\ViceHook.def" (
  echo The ViceHook SDK has neither ViceHook.lib nor ViceHook.def.
  goto fail
)
lib /nologo /machine:x64 /def:"%VICEHOOK_SDK%\ViceHook.def" /out:build\ViceHook.lib >nul
if errorlevel 1 (
  echo Could not make ViceHook.lib from %VICEHOOK_SDK%\ViceHook.def.
  goto fail
)
set "VHLIBDIR=%~dp0build"
:have_lib

rem ---- 3. EZKerosene.asi -------------------------------------------------------------------------
rem The version info Windows shows for EZKerosene.asi (src\EZKerosene.rc, from src\version.h; 0.12.0). rc.exe comes with the
rem Windows SDK that the C++ workload installs. Without it the build goes on with a warning, and release.bat refuses
rem the result, so no release ships without its version info.
set "RES="
if not exist build mkdir build
where rc >nul 2>&1
if errorlevel 1 (
  echo Warning: rc.exe ^(Windows SDK^) not found: EZKerosene.asi is built without its version info.
) else (
  rc /nologo /Isrc /fo build\EZKerosene.res src\EZKerosene.rc
  if errorlevel 1 goto fail
  set "RES=build\EZKerosene.res"
  rem Pack data\ into the .asi as RCDATA named by relative path (src\util.cpp, embedded). themes\ stays out: it is for the user's own files.
  powershell -NoProfile -Command "$q=[char]34; $r=(Resolve-Path 'data').Path; Get-ChildItem $r -Recurse -File | ForEach-Object { $n=$_.FullName.Substring($r.Length+1); if ($n -notlike 'themes\*') { $q+$n.Replace('\','/')+$q+' RCDATA '+$q+$_.FullName.Replace('\','\\')+$q } } | Set-Content -Encoding ASCII build\data.rc"
  if errorlevel 1 goto fail
  rc /nologo /fo build\data.res build\data.rc
  if errorlevel 1 goto fail
  set "RES=build\EZKerosene.res build\data.res"
)
rem The finished files go to build\dist (what Vodka's mods folder gets). A lab build goes beside it, never into dist.
set "OUTASI=build\dist\EZKerosene.asi"
if defined LAB_FLAG set "OUTASI=build\EZKerosene-lab.asi"
if not exist build\dist mkdir build\dist
if defined LAB_FLAG (echo Building EZKerosene.asi WITH THE DEVELOPER LAB ^(not for release^)...) else echo Building EZKerosene.asi...
rem /Brepro: the same source always builds the same EZKerosene.asi, byte for byte (no time stamps), so a build checked
rem (or sent to an antivirus vendor) before a release is the very file the release ships.

cl /nologo /std:c++17 /O2 /EHsc /MT /LD /utf-8 /W3 /Brepro /D_CRT_SECURE_NO_WARNINGS %LAB_FLAG% /I"%VICEHOOK_SDK%\inc" /Isrc /Fobuild\ src\*.cpp %RES% /link /Brepro /LIBPATH:"%VHLIBDIR%" ViceHook.lib user32.lib gdi32.lib /OUT:%OUTASI% > build\cl.log 2>&1
set "CL_ERR=%errorlevel%"
rem The compiler's output is kept in build\cl.log (what failed, for a report), and shown here as before.
type build\cl.log
if not "%CL_ERR%"=="0" goto fail

echo.
if defined LAB_FLAG (
  echo Built %OUTASI% with the developer lab ^(mods\EZKerosene\lab.run^). Don't share this build:
  echo release.bat builds the release without it.
) else (
  echo Built %OUTASI%
)
echo.
rem build\dist is what goes into Vodka's mods folder: the .asi (data packed inside) and, if VICEHOOK_DLL is set, ViceHook.dll.
rem ViceHook.dll: the copy in third-party\vicehook, or the one VICEHOOK_DLL points to.
if not defined VICEHOOK_DLL set "VICEHOOK_DLL=%~dp0third-party\vicehook\ViceHook.dll"
if not defined LAB_FLAG rmdir /s /q build\dist\EZKerosene 2>nul
if not defined LAB_FLAG if exist "%VICEHOOK_DLL%" copy /y "%VICEHOOK_DLL%" build\dist\ViceHook.dll >nul
if not defined LAB_FLAG if not exist build\dist\ViceHook.dll echo ViceHook.dll not found at %VICEHOOK_DLL%
if not defined LAB_FLAG echo Files for Vodka's mods folder: build\dist
goto done

:fail
echo.
echo Build stopped.
set "BUILD_FAILED=1"

:done
if defined PAUSE_AT_END (
  echo.
  pause
)
if defined BUILD_FAILED exit /b 1
exit /b 0
