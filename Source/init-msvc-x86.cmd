@echo off
rem Locate an installed Visual Studio x86 C++ toolchain without assuming its version or location.
if defined VSCMD_ARG_TGT_ARCH if /I "%VSCMD_ARG_TGT_ARCH%"=="x86" exit /b 0
set "_vcvars="
if not exist "%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" (
  echo Visual Studio Installer or C++ Build Tools not found.
  exit /b 1
)
for /f "usebackq delims=" %%I in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find VC\Auxiliary\Build\vcvars32.bat`) do set "_vcvars=%%I"
if not defined _vcvars (
  echo Install the Desktop development with C++ workload and Windows SDK.
  exit /b 1
)
call "%_vcvars%"
exit /b %errorlevel%
