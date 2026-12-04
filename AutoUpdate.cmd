@echo off
setlocal EnableExtensions
set "DIR=%~dp0"
if "%DIR:~-1%"=="\" set "DIR=%DIR:~0,-1%"
set "REMOTE_MANIFEST=%TEMP%\csp_remote_manifest.json"
set "ZIP=%TEMP%\csp_auto_update.zip"
set "EXTRACT=%TEMP%\csp_auto_update_ext"
set "LOG=%DIR%\csp-update-log.txt"
set "RESULT=ok"
set "SOURCE=raw"
set "CB=?t=%RANDOM%%RANDOM%"

if not exist "%DIR%\manifest.json" (
  set "RESULT=local_manifest_missing"
  goto :end
)

rem ---- 1) Remote manifest: raw GitHub -> jsDelivr -> githack ----
set "BASE=https://raw.githubusercontent.com/sanjaynag28-jpg/csp/main"
call :get_manifest
if not errorlevel 1 goto :have_base
set "SOURCE=jsdelivr"
set "BASE=https://cdn.jsdelivr.net/gh/sanjaynag28-jpg/csp@main"
call :get_manifest
if not errorlevel 1 goto :have_base
rem Release asset: alag domain, raw/jsDelivr dono block ho to bhi chalta hai.
set "SOURCE=release"
set "BASE=https://github.com/sanjaynag28-jpg/csp/releases/download/setup"
call :get_manifest
if not errorlevel 1 goto :have_base
set "SOURCE=githack"
set "BASE=https://raw.githack.com/sanjaynag28-jpg/csp/main"
call :get_manifest
if not errorlevel 1 goto :have_base
set "RESULT=manifest_download_failed"
goto :end

:have_base
call :read_version "%REMOTE_MANIFEST%"
set "RV=%RDV%"
if not defined RV (
  set "RESULT=remote_version_parse_failed"
  goto :end
)
call :read_version "%DIR%\manifest.json"
set "LV=%RDV%"
if not defined LV (
  set "RESULT=local_version_parse_failed"
  goto :end
)

if /i "%RV%"=="%LV%" (
  set "RESULT=already_latest_v%LV%"
  goto :end
)

rem Downgrade kabhi na karein (CDN purana version de sakta hai).
call :ver_gt "%RV%" "%LV%"
if errorlevel 1 (
  set "RESULT=no_downgrade_local_v%LV%_remote_v%RV%"
  goto :end
)

rem ---- 2) ZIP download + verify ----
curl.exe -L --fail --silent --show-error --connect-timeout 10 --max-time 120 --retry 2 --retry-delay 2 "%BASE%/CSP-Automation-Latest.zip%CB%" -o "%ZIP%" >nul 2>&1
if errorlevel 1 (
  set "RESULT=zip_download_failed"
  goto :end
)

tar.exe -tf "%ZIP%" >nul 2>&1
if errorlevel 1 (
  set "RESULT=zip_invalid"
  goto :end
)

if exist "%EXTRACT%" rmdir /s /q "%EXTRACT%" >nul 2>&1
mkdir "%EXTRACT%" >nul 2>&1
tar.exe -xf "%ZIP%" -C "%EXTRACT%" manifest.json background.js content.js styles.css config.json README.txt Install-Guide.html >nul 2>&1
if errorlevel 1 (
  set "RESULT=extract_failed"
  goto :end
)
rem Naya installer ZIP me ho to bhi update karo (purane ZIP me na ho to ignore).
tar.exe -xf "%ZIP%" -C "%EXTRACT%" CSP-Setup.cmd >nul 2>&1

call :read_version "%EXTRACT%\manifest.json"
set "XV=%RDV%"
if /i not "%XV%"=="%RV%" (
  set "RESULT=zip_version_mismatch_expected_v%RV%_got_v%XV%"
  goto :end
)

rem ---- 3) Copy: code files pehle, manifest.json SABSE LAST ----
rem (manifest last = extension ko tab reload karna chahiye jab sab files ready hon)
for %%F in (background.js content.js styles.css config.json README.txt Install-Guide.html CSP-Setup.cmd) do (
  if exist "%EXTRACT%\%%F" (
    copy /y "%EXTRACT%\%%F" "%DIR%\%%F" >nul 2>&1
    if errorlevel 1 (
      set "RESULT=copy_failed_%%F"
      goto :end
    )
  )
)
copy /y "%EXTRACT%\manifest.json" "%DIR%\manifest.json" >nul 2>&1
if errorlevel 1 (
  set "RESULT=copy_failed_manifest.json"
  goto :end
)
set "RESULT=updated_v%LV%_to_v%RV%"

:end
del "%ZIP%" >nul 2>&1
del "%REMOTE_MANIFEST%" >nul 2>&1
if exist "%EXTRACT%" rmdir /s /q "%EXTRACT%" >nul 2>&1
> "%LOG%" echo [%date% %time%] %RESULT% ^(source: %SOURCE%^)
exit /b 0

:get_manifest
curl.exe -L --fail --silent --show-error --connect-timeout 10 --max-time 60 --retry 2 --retry-delay 2 "%BASE%/manifest.json%CB%" -o "%REMOTE_MANIFEST%" >nul 2>&1
exit /b %errorlevel%

:read_version
set "RDV="
for /f "tokens=2 delims=:" %%A in ('findstr /i /c:"\"version\":" "%~1"') do set "RDV=%%A"
set "RDV=%RDV: =%"
set "RDV=%RDV:"=%"
set "RDV=%RDV:,=%"
set "RDV=%RDV:	=%"
exit /b 0

rem Return 0 if version %1 is newer than %2, else 1.
:ver_gt
setlocal EnableDelayedExpansion
set "VA=%~1"
set "VB=%~2"
for /f "tokens=1,2,3 delims=." %%a in ("!VA!") do (
  set "A1=%%a"
  set "A2=%%b"
  set "A3=%%c"
)
for /f "tokens=1,2,3 delims=." %%a in ("!VB!") do (
  set "B1=%%a"
  set "B2=%%b"
  set "B3=%%c"
)
if not defined A2 set "A2=0"
if not defined A3 set "A3=0"
if not defined B2 set "B2=0"
if not defined B3 set "B3=0"
if !A1! GTR !B1! ( endlocal & exit /b 0 )
if !A1! LSS !B1! ( endlocal & exit /b 1 )
if !A2! GTR !B2! ( endlocal & exit /b 0 )
if !A2! LSS !B2! ( endlocal & exit /b 1 )
if !A3! GTR !B3! ( endlocal & exit /b 0 )
endlocal & exit /b 1
