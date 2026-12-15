@echo off
rem EZ Kerosene - zip for Vodka: dist\EZKerosene-<version>.zip, laid out as the folder beside vodka.exe.
rem Run build.bat first. Needs ViceHook.dll (set VICEHOOK_DLL to its path; this repo only has its SDK).
setlocal
if "%VICEHOOK_DLL%"=="" (echo Set VICEHOOK_DLL to the path of ViceHook.dll & exit /b 1)
if not exist "%VICEHOOK_DLL%" (echo %VICEHOOK_DLL% not found & exit /b 1)
if not exist build\dist\EZKerosene.asi (echo build\dist\EZKerosene.asi is missing: run build.bat & exit /b 1)
for /f "tokens=3 delims= " %%V in ('findstr /c:"define KEROSENE_VERSION_STRING" src\version.h') do set "VER=%%~V"
set "STAGE=dist\stage\EZKerosene-%VER%"
rmdir /s /q dist\stage 2>nul
mkdir "%STAGE%\mods\EZKerosene" || exit /b 1
copy /y build\dist\EZKerosene.asi "%STAGE%\mods\" >nul || exit /b 1
copy /y "%VICEHOOK_DLL%" "%STAGE%\mods\ViceHook.dll" >nul || exit /b 1
xcopy /e /i /q /y data "%STAGE%\mods\EZKerosene" >nul || exit /b 1
copy /y INSTALL.txt "%STAGE%\" >nul || exit /b 1
copy /y LICENSE "%STAGE%\LICENSE-Kerosene.txt" >nul || exit /b 1
copy /y release\THIRD-PARTY.txt "%STAGE%\" >nul || exit /b 1
powershell -NoProfile -Command "Compress-Archive -Force -Path '%STAGE%' -DestinationPath 'dist\EZKerosene-%VER%.zip'" || exit /b 1
echo dist\EZKerosene-%VER%.zip
