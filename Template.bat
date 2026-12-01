@echo off

setlocal enableDelayedExpansion

for /F "usebackq delims=" %%A in ("Day0Input.txt") do (
    set "line=%%A"
)

echo Result: %result%
rem Result: 

pause
