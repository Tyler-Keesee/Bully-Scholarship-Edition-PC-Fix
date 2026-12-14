@echo off
setlocal
cd /d "%~dp0"
call "%~dp0init-msvc-x86.cmd"
if errorlevel 1 exit /b 1
cl /nologo /LD /O2 /MT /EHsc /W4 Tyler.BullyFix.cpp user32.lib /link /OUT:Tyler.BullyFix.asi
exit /b %errorlevel%
