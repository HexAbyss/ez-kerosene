@echo off
rem EZ Kerosene - one zip to extract into Vodka's mods folder: dist\EZKerosene.zip.
rem Run build.bat first: it puts EZKerosene.asi and ViceHook.dll in build\dist, and this zips both.
rem The files sit at the top of the zip, so extracting it into mods needs no folder fixing.
setlocal
if not exist build\dist\ViceHook.dll (echo build\dist\ViceHook.dll is missing: run build.bat & exit /b 1)
if not exist build\dist\EZKerosene.asi (echo build\dist\EZKerosene.asi is missing: run build.bat & exit /b 1)
set "STAGE=dist\stage"
rmdir /s /q "%STAGE%" 2>nul
mkdir "%STAGE%" || exit /b 1
copy /y build\dist\EZKerosene.asi "%STAGE%\" >nul || exit /b 1
copy /y build\dist\ViceHook.dll "%STAGE%\" >nul || exit /b 1
rem One licences file: Kerosene's, ViceHook's and the third-party notices.
> "%STAGE%\EZKerosene-licenses.txt" echo EZ Kerosene is a fork of Kerosene by ACDevkit and its contributors, MIT licence.
>> "%STAGE%\EZKerosene-licenses.txt" echo.
>> "%STAGE%\EZKerosene-licenses.txt" type LICENSE
>> "%STAGE%\EZKerosene-licenses.txt" echo.
>> "%STAGE%\EZKerosene-licenses.txt" echo ---- ViceHook, MIT licence ----
>> "%STAGE%\EZKerosene-licenses.txt" type third-party\vicehook\ViceHook-LICENSE.txt
>> "%STAGE%\EZKerosene-licenses.txt" echo.
>> "%STAGE%\EZKerosene-licenses.txt" echo ---- Third-party notices ----
>> "%STAGE%\EZKerosene-licenses.txt" type release\THIRD-PARTY.txt
del /q dist\EZKerosene.zip 2>nul
powershell -NoProfile -Command "Compress-Archive -Force -Path '%STAGE%\*' -DestinationPath 'dist\EZKerosene.zip'" || exit /b 1
echo dist\EZKerosene.zip
