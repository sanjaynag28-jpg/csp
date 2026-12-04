@echo off
setlocal EnableExtensions EnableDelayedExpansion
title CSP Automation Helper - Setup Wizard

set "APPNAME=CSP Automation Helper"
set "TASK=CSP-Automation-AutoUpdate"
set "DEFAULT_TARGET=%USERPROFILE%\CSP-Automation"
set "ZIP=%TEMP%\csp_setup_download.zip"
set "STAGE=%TEMP%\csp_setup_stage"
set "REMOTE_MANIFEST=%TEMP%\csp_setup_manifest.json"
set "HERE=%~dp0"
set "TEST="
set "FORCE_FRESH="
rem shift %0 ko bhi hila deta hai, isliye args seedha check karo.
if /i "%~1"=="--test" set "TEST=1"
if /i "%~1"=="--fresh" set "FORCE_FRESH=1"
if /i "%~2"=="--test" set "TEST=1"
if /i "%~2"=="--fresh" set "FORCE_FRESH=1"
if /i "%~3"=="--test" set "TEST=1"
if /i "%~3"=="--fresh" set "FORCE_FRESH=1"

set "BASE=https://raw.githubusercontent.com/sanjaynag28-jpg/csp/main"
set "SOURCE=raw"
set "CB=?t=%RANDOM%%RANDOM%"

cls
echo ========================================================
echo     CSP Automation Helper - Setup / Update Wizard
echo ========================================================
echo.

rem ========================================================
rem STEP 1 - Target folder
rem ========================================================
echo [1/6] Install folder check...
set "TARGET="
set "MODE=install"

rem Chrome me jo folder actually load hai wahi sabse sahi target hai.
if not defined FORCE_FRESH call :detect_chrome

rem Installer khud extension folder ke andar ho to wahi update karo.
if not defined TARGET if exist "%HERE%manifest.json" (
  findstr /i /c:"CSP Automation Helper" "%HERE%manifest.json" >nul 2>&1
  if not errorlevel 1 (
    set "TARGET=%HERE%"
    set "MODE=update"
  )
)

rem Fallback: common folders me purani copy dhoondo.
if not defined FORCE_FRESH if not defined TARGET call :detect_existing
if not defined TARGET (
  set "TARGET=%DEFAULT_TARGET%"
  set "MODE=install"
)
if "%TARGET:~-1%"=="\" set "TARGET=%TARGET:~0,-1%"

echo        Folder : %TARGET%
if /i "%MODE%"=="update" (
  echo        Mode   : Update in place ^(settings safe^)
) else (
  echo        Mode   : Fresh install
)
echo.

rem ========================================================
rem STEP 2 - Latest version
rem ========================================================
echo [2/6] Checking latest version on GitHub...

call :get_manifest
if not errorlevel 1 goto :manifest_ok
set "SOURCE=jsdelivr"
set "BASE=https://cdn.jsdelivr.net/gh/sanjaynag28-jpg/csp@main"
call :get_manifest
if not errorlevel 1 goto :manifest_ok
rem Release asset: alag domain, raw/jsDelivr dono block ho to bhi chalta hai.
set "SOURCE=release"
set "BASE=https://github.com/sanjaynag28-jpg/csp/releases/download/setup"
call :get_manifest
if not errorlevel 1 goto :manifest_ok
set "SOURCE=githack"
set "BASE=https://raw.githack.com/sanjaynag28-jpg/csp/main"
call :get_manifest
if not errorlevel 1 goto :manifest_ok
goto :fail_network

:manifest_ok
call :read_version "%REMOTE_MANIFEST%"
set "RV=%RDV%"
if not defined RV goto :fail_network
echo        Latest : v%RV%
echo.

rem ========================================================
rem STEP 3 - Download
rem ========================================================
echo [3/6] Downloading v%RV% package...
echo.
curl.exe -L --fail --show-error --progress-bar --connect-timeout 10 --max-time 300 "%BASE%/CSP-Automation-Latest.zip%CB%" -o "%ZIP%"
if errorlevel 1 goto :fail_download
echo.
echo.

rem ========================================================
rem STEP 4 - Verify + extract
rem ========================================================
echo [4/6] Verifying and extracting package...
tar.exe -tf "%ZIP%" >nul 2>&1
if errorlevel 1 goto :fail_zip
if exist "%STAGE%" rmdir /s /q "%STAGE%" >nul 2>&1
mkdir "%STAGE%" >nul 2>&1
tar.exe -xf "%ZIP%" -C "%STAGE%" manifest.json background.js content.js styles.css config.json README.txt Install-Guide.html AutoUpdate.cmd Setup-AutoUpdate.cmd Remove-AutoUpdate.cmd >nul 2>&1
if errorlevel 1 goto :fail_zip
rem Naya installer ZIP me ho to use karo (purane ZIP me na ho to ignore).
tar.exe -xf "%ZIP%" -C "%STAGE%" CSP-Setup.cmd >nul 2>&1
call :read_version "%STAGE%\manifest.json"
set "XV=%RDV%"
if /i not "%XV%"=="%RV%" goto :fail_zip
echo        Package OK - v%XV%
echo.

rem ========================================================
rem STEP 5 - Install files
rem ========================================================
echo [5/6] Installing files...
if not exist "%TARGET%" mkdir "%TARGET%" >nul 2>&1
if not exist "%TARGET%" goto :fail_target

set /a N=0
for %%F in (background.js content.js styles.css config.json README.txt Install-Guide.html AutoUpdate.cmd Setup-AutoUpdate.cmd Remove-AutoUpdate.cmd manifest.json) do (
  set /a N+=1
  call :copy_one "%%F"
  if errorlevel 1 goto :fail_copy
)

rem installer ka latest copy bhi folder me rakh do
if exist "%STAGE%\CSP-Setup.cmd" (
  copy /y "%STAGE%\CSP-Setup.cmd" "%TARGET%\CSP-Setup.cmd" >nul 2>&1
) else (
  copy /y "%~f0" "%TARGET%\CSP-Setup.cmd" >nul 2>&1
)

rem purani Defender-flagged files hata do
for %%F in (AutoUpdateSilent.vbs Update.ps1 Setup-AutoUpdate.bat Update.bat Remove-AutoUpdate.bat) do (
  if exist "%TARGET%\%%F" del /f /q "%TARGET%\%%F" >nul 2>&1
)
echo        Files installed.
echo.

rem ========================================================
rem STEP 6 - Auto-update task
rem ========================================================
echo [6/6] Setting up automatic updates...
schtasks /Delete /TN "%TASK%" /F >nul 2>&1
schtasks /Delete /TN "%TASK%-Logon" /F >nul 2>&1

set "RUNQ=\"%TARGET%\AutoUpdate.cmd\""
net session >nul 2>&1
if %errorlevel%==0 (
  echo        Admin mode: silent background updates.
  set "RU=/RU SYSTEM"
) else (
  echo        User mode: har 15 min chhoti window flash ho sakti hai.
  echo        Silent ke liye is setup ko Run as administrator chalayein.
  set "RU="
)

schtasks /Create /TN "%TASK%" /TR "%RUNQ%" /SC MINUTE /MO 15 /F %RU% >nul 2>&1
if errorlevel 1 (
  echo        [WARN] Auto-update task create nahi hua.
  echo               Setup ko Right-Click -^> Run as administrator chalayein.
) else (
  if defined RU schtasks /Create /TN "%TASK%-Logon" /TR "%RUNQ%" /SC ONLOGON /F %RU% >nul 2>&1
  echo        Auto-update ON - every 15 minutes.
)

echo.
echo        First update check...
call "%TARGET%\AutoUpdate.cmd"
type "%TARGET%\csp-update-log.txt" 2>nul
echo.

rem ========================================================
rem DONE
rem ========================================================
echo ========================================================
echo     INSTALL COMPLETE - v%RV%
echo ========================================================
echo     Folder : %TARGET%
echo.
if /i "%MODE%"=="update" (
  echo     Extension isi folder se load hai to ~30 sec me
  echo     apne aap reload ho jayega.
  echo     Agar na ho: chrome://extensions -^> Reload dabaayein.
) else (
  echo     Chrome me extension load karein - ek baar:
  echo       1. Developer mode ON
  echo       2. Load unpacked - ye folder chunein:
  echo          %TARGET%
  echo       3. DigiPay kholo - TEST123 verify karein
  echo.
  echo     Folder path clipboard me copy kar diya gaya hai.
  echo %TARGET%| clip >nul 2>&1
)
echo.

if not defined TEST (
  call :open_chrome_extensions
  pause
) else (
  echo [TEST MODE] Chrome launch/pause skipped.
)

del "%ZIP%" >nul 2>&1
del "%REMOTE_MANIFEST%" >nul 2>&1
if exist "%STAGE%" rmdir /s /q "%STAGE%" >nul 2>&1
exit /b 0

rem ========================================================
rem SUBROUTINES
rem ========================================================

:get_manifest
curl.exe -L --fail --silent --show-error --connect-timeout 10 --max-time 60 "%BASE%/manifest.json%CB%" -o "%REMOTE_MANIFEST%" >nul 2>&1
exit /b %errorlevel%

:read_version
set "RDV="
for /f "tokens=2 delims=:" %%A in ('findstr /i /c:"\"version\":" "%~1"') do set "RDV=%%A"
set "RDV=%RDV: =%"
set "RDV=%RDV:"=%"
set "RDV=%RDV:,=%"
set "RDV=%RDV:	=%"
exit /b 0

:copy_one
set "F=%~1"
set "SRC=%STAGE%\%F%"
set "DST=%TARGET%\%F%"
if not exist "%SRC%" (
  echo        [FAIL] %F% missing in package
  exit /b 1
)
set /a TRY=0
:copy_retry
copy /y "%SRC%" "%DST%" >nul 2>&1
if not errorlevel 1 (
  echo        [!N!/10] %F%
  exit /b 0
)
set /a TRY+=1
if !TRY! GEQ 3 (
  echo        [FAIL] %F% - file locked?
  exit /b 1
)
timeout /t 2 >nul
goto :copy_retry

:detect_chrome
rem Chrome ki Secure Preferences se actual loaded (unpacked) extension folder.
for /f "usebackq delims=" %%P in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "$b=Join-Path $env:LOCALAPPDATA 'Google\Chrome\User Data'; Get-ChildItem $b -Directory -ErrorAction SilentlyContinue | ForEach-Object { $p=Join-Path $_.FullName 'Secure Preferences'; if(Test-Path $p){ try { $j=Get-Content $p -Raw -ErrorAction Stop | ConvertFrom-Json; $s=$j.extensions.settings; if($s){ $s.PSObject.Properties | ForEach-Object { $v=$_.Value; if($v.path){ $m=Join-Path $v.path 'manifest.json'; if(Test-Path $m){ try { $mf=Get-Content $m -Raw -ErrorAction Stop | ConvertFrom-Json; if($mf.name -eq 'CSP Automation Helper'){ $v.path } } catch {} } } } } } catch {} } } | Select-Object -Unique"`) do (
  if not defined TARGET (
    set "TARGET=%%P"
    set "MODE=update"
  )
)
exit /b 0

:detect_existing
for %%R in ("%USERPROFILE%\Downloads" "%USERPROFILE%\Desktop" "%USERPROFILE%" "C:\" "D:\") do (
  if exist "%%~R" (
    for /d %%D in ("%%~R\CSP-Automation*") do (
      if exist "%%D\manifest.json" (
        findstr /i /c:"CSP Automation Helper" "%%D\manifest.json" >nul 2>&1
        if not errorlevel 1 if not defined TARGET (
          set "TARGET=%%D"
          set "MODE=update"
        )
      )
    )
  )
)
exit /b 0

:open_chrome_extensions
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" (
  start "" "%CHROME%" "chrome://extensions"
) else (
  start "" "https://github.com/sanjaynag28-jpg/csp/blob/main/Install-Guide.html"
)
exit /b 0

rem ========================================================
rem ERROR HANDLERS
rem ========================================================
:fail_network
echo.
echo [ERROR] GitHub se connect nahi ho paya.
echo         Internet check karke dobara try karein.
goto :fail_end

:fail_download
echo.
echo [ERROR] Package download fail hua. Dobara try karein.
goto :fail_end

:fail_zip
echo.
echo [ERROR] Package verify nahi hua. Dobara try karein.
goto :fail_end

:fail_target
echo.
echo [ERROR] Install folder create nahi ho paya.
echo         Folder permission check karein.
goto :fail_end

:fail_copy
echo.
echo [ERROR] File copy fail hua. Chrome band karke dobara try karein.
goto :fail_end

:fail_end
echo.
del "%ZIP%" >nul 2>&1
del "%REMOTE_MANIFEST%" >nul 2>&1
if exist "%STAGE%" rmdir /s /q "%STAGE%" >nul 2>&1
if not defined TEST pause
exit /b 1
