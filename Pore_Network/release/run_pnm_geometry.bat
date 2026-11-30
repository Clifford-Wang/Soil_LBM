@echo off
setlocal
cd /d "%~dp0"
if not exist "input" mkdir "input"
if not exist "output" mkdir "output"
if not exist "SoilPoreNetworkGeometry.exe" (
  echo [ERROR] SoilPoreNetworkGeometry.exe not found. Download it from Releases.
  pause
  exit /b 1
)
"%~dp0SoilPoreNetworkGeometry.exe" "%~dp0config_pnm_geometry.txt"
set "pnm_error=%ERRORLEVEL%"
echo Exit code: %pnm_error%
pause
exit /b %pnm_error%
