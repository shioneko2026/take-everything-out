@echo off
setlocal enabledelayedexpansion

set "BASE=%~dp0"

for /r "%BASE%" %%F in (*) do (
    if /i not "%%F"=="%~f0" (
        move "%%F" "%BASE%"
    )
)

:: Remove empty subdirectories (deepest first)
for /f "delims=" %%D in ('dir /s /b /ad "%BASE%" 2^>nul ^| sort /r') do (
    rd "%%D" 2>nul
)

echo Done.
pause
