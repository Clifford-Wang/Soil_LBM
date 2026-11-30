@echo off
setlocal
cd /d "%~dp0"
if not exist "LBM_Melting_MRT_FVM.exe" (
  echo [ERROR] Download LBM_Melting_MRT_FVM.exe from the GitHub Release.
  pause
  exit /b 1
)
"LBM_Melting_MRT_FVM.exe" --config "%~dp0config_fvm.ini"
set "EXITCODE=%ERRORLEVEL%"
echo.
echo Exit code: %EXITCODE%
pause
exit /b %EXITCODE%
