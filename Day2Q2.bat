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

set "count[r]=0"
set "count[o]=0"
set "count[y]=0"
set "count[g]=0"
set "count[b]=0"
set "count[v]=0"

set "currentPosition=0"
:LOOP_START
    set "currentColour=!line:~%currentPosition%,1!"
    set /A "currentPosition+=1"

    if "%currentColour%"=="" (
        goto :LOOP_END
    )

    set /A "count[%currentColour%]+=1"

    goto :LOOP_START

:LOOP_END

set "totalDistance=0"
set "currentColour=r"

for %%i in (r v b g y o) do (
    if !count[%%i]! NEQ 0 (
        rem Current colour to New colour - once and only once
        for %%z in (!currentColour!) do (
            set /A "distance=!pos[%%i]!-!pos[%%z]!"
            if !distance! LEQ 0 (
                set /A "distance+=6"
            )
            set /A "totalDistance+=!distance!"
        )

        set "currentColour=%%i"

        rem Current colour to Current colour
        set /A "distance=(!count[%%i]!-1)*6"
        set /A "totalDistance+=distance"
    )
)

echo Result: %totalDistance%

pause
