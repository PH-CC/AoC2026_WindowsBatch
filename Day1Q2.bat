@echo off

setlocal enableDelayedExpansion

set "utilFolder=Day1Utils"

mkdir "Day1Utils" 2>nul
break>"Day1Utils/Q2Count.txt"

for /F "usebackq delims=" %%A in ("Day1Input.txt") do (
    set "line=%%A"

    if defined count[!line!] (
        set /A "count[!line!]+=1"
    ) else (
        set "count[!line!]=1"
    )
)

for /L %%i in (100, 1, 1000) do (
    set "count=000000!count[%%i]!"
    set "count=!count:~-4!"

    if defined count[%%i] (
        echo !count! %%i>>"Day1Utils/Q2Count.txt"
    )
)

sort "Day1Utils\Q2Count.txt" /o "Day1Utils\Q2CountSorted.txt"

set "idx=0"
set "result=1"
for /F "usebackq tokens=1,2 delims= " %%A in ("Day1Utils\Q2CountSorted.txt") do (
    echo %%B

    set /A "result*=%%B"

    set /A "idx+=1"

    if !idx! GEQ 3 (
        goto :LOOP_END
    )
)

:LOOP_END

echo Result: %result%

pause
