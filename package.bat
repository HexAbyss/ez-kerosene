@echo off
rem EZ Kerosene - zip for Vodka: dist\EZKerosene-<version>.zip, laid out as the folder beside vodka.exe.
rem Run build.bat first: it puts EZKerosene.asi and ViceHook.dll in build\dist, and this zips both.
setlocal
if not exist build\dist\ViceHook.dll (echo build\dist\ViceHook.dll is missing: run build.bat & exit /b 1)
if not exist build\dist\EZKerosene.asi (echo build\dist\EZKerosene.asi is missing: run build.bat & exit /b 1)
for /f "tokens=3 delims= " %%V in ('findstr /c:"define KEROSENE_VERSION_STRING" src\version.h') do set "VER=%%~V"
set "STAGE=dist\stage\EZKerosene-%VER%"
rmdir /s /q dist\stage 2>nul
mkdir "%STAGE%\mods" || exit /b 1
copy /y build\dist\EZKerosene.asi "%STAGE%\mods\" >nul || exit /b 1
copy /y build\dist\ViceHook.dll "%STAGE%\mods\" >nul || exit /b 1
copy /y INSTALL.txt "%STAGE%\" >nul || exit /b 1
copy /y LICENSE "%STAGE%\LICENSE-Kerosene.txt" >nul || exit /b 1
copy /y release\THIRD-PARTY.txt "%STAGE%\" >nul || exit /b 1
powershell -NoProfile -Command "Compress-Archive -Force -Path '%STAGE%' -DestinationPath 'dist\EZKerosene-%VER%.zip'" || exit /b 1
echo dist\EZKerosene-%VER%.zip
