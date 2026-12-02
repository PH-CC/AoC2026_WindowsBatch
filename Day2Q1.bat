@echo off

setlocal enableDelayedExpansion

for /F "usebackq delims=" %%A in ("Day2Input.txt") do (
    set "line=%%A"
)

set "pos[r]=0"
set "pos[o]=1"
set "pos[y]=2"
set "pos[g]=3"
set "pos[b]=4"
set "pos[v]=5"

set "currentPosition=0"
set "previousColour=r"
set "totalDistance=0"
:LOOP_START
    set "currentColour=!line:~%currentPosition%,1!"
    set /A "currentPosition+=1"

    if "%currentColour%"=="" (
        goto :LOOP_END
    )

    set /A "distance=!pos[%currentColour%]!-!pos[%previousColour%]!"

    if %distance% LEQ 0 (
        set /A "distance+=6"
    )

    set /A "totalDistance+=%distance%"

    set "previousColour=%currentColour%"

    goto :LOOP_START

:LOOP_END

echo Result: %totalDistance%

pause
