@echo off
setlocal EnableExtensions
set "TASK=CSP-Automation-AutoUpdate"
set "DIR=%~dp0"
if "%DIR:~-1%"=="\" set "DIR=%DIR:~0,-1%"
set "RUN=%DIR%\AutoUpdate.cmd"
set "RUNQ=\"%RUN%\""

echo ========================================================
echo   CSP Automation Helper - Auto-Update Setup
echo ========================================================
echo.

if not exist "%RUN%" (
  echo [ERROR] AutoUpdate.cmd is folder me nahi mila.
  echo         Setup-AutoUpdate.cmd ko usi folder me rakhein jahan
  echo         manifest.json aur AutoUpdate.cmd hain.
  pause
  exit /b 1
)

if not exist "%DIR%\manifest.json" (
  echo [ERROR] Yeh extension ka folder nahi lagta - manifest.json nahi mila.
  echo         Setup-AutoUpdate.cmd ko extension wale folder me chalayein.
  pause
  exit /b 1
)

schtasks /Delete /TN "%TASK%" /F >nul 2>&1
schtasks /Delete /TN "%TASK%-Logon" /F >nul 2>&1

net session >nul 2>&1
if %errorlevel%==0 (
  echo [OK] Administrator mode: updates silent background me chalenge.
  set "RU=/RU SYSTEM"
) else (
  echo [INFO] Administrator nahi hai: har 15 min ek chhoti black window flash ho sakti hai.
  echo        Silent ke liye is file par Right-Click -^> Run as administrator karein.
  set "RU="
)

schtasks /Create /TN "%TASK%" /TR "%RUNQ%" /SC MINUTE /MO 15 /F %RU% >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Scheduled task create nahi hua.
  echo         Is file par Right-Click -^> Run as administrator karke try karein.
  pause
  exit /b 1
)

schtasks /Query /TN "%TASK%" >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Task ban gaya lekin verify nahi ho raha. Dobara try karein.
  pause
  exit /b 1
)

if defined RU (
  schtasks /Create /TN "%TASK%-Logon" /TR "%RUNQ%" /SC ONLOGON /F %RU% >nul 2>&1
)

echo.
echo [OK] Auto-Update chalu ho gaya!
echo      Folder: %DIR%
echo      Ab har 15 minute me naya version apne aap install hoga.
echo.
echo Pehla update check chala rahe hain...
call "%RUN%"
echo.
echo Result: 
type "%DIR%\csp-update-log.txt"
echo.
echo Ho gaya. Auto-update band karna ho to Remove-AutoUpdate.cmd chalayein.
echo.
pause
exit /b 0
