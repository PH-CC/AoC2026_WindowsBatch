@echo off

setlocal enableDelayedExpansion

set "nButtons=9"
set /A "maxButtonIdx=!nButtons!-1"

for /F "usebackq delims=" %%A in ("Day5Input.txt") do (
    set "line=%%A"
    set "line=!line:[=!"
    set "line=!line:]=!"
    set "line=!line:->==!"

    for /F "tokens=1-9 delims= " %%a in ("!line!") do (
        set "button[0]=%%a"
        set "button[1]=%%b"
        set "button[2]=%%c"
        set "button[3]=%%d"
        set "button[4]=%%e"
        set "button[5]=%%f"
        set "button[6]=%%g"
        set "button[7]=%%h"
        set "button[8]=%%i"
    )

    for /L %%i in (0, 1, !maxButtonIdx!) do (
        call StrLen.bat "!button[%%i]!" buttonLength[%%i]
    )
)

set "sum=0"
for /L %%i in (0, 1, !nButtons!) do (
    set "display=0"
    call :OPERATION "!display!" "%%i" display1
    for /L %%j in (0, 1, !nButtons!) do (
        call :OPERATION "!display1!" "%%j" display2
        for /L %%k in (0, 1, !nButtons!) do (
            call :OPERATION "!display2!" "%%k" display3
            if not defined result[!display3!] (
                set /A "sum+=!display3!"
                set "result[!display3!]=1"
            )
        )
    )
)

goto :RESULT

:OPERATION

set "currentDisplay=%~1"
set "buttonIdx=%~2"

for %%z in (!buttonIdx!) do (
    if not defined button[%%z] (
        rem No button pressed
    ) else if !buttonLength[%%z]! EQU 1 (
        rem [A] - Append A to the back
        if !currentDisplay! EQU 0 (
            set "currentDisplay=!button[%%z]!"
        ) else (
            set "currentDisplay=!currentDisplay!!button[%%z]!"
        )
    ) else if "!button[%%z]!"=="oct" (
        rem [oct] - Convert dec to oct
        set "quotient=!currentDisplay!"
        set "currentDisplay="
        for /L %%m in (0, 1, 10000) do (
            set /A "remainder=!quotient! %% 8"
            set /A "quotient=!quotient! / 8"
            set "currentDisplay=!remainder!!currentDisplay!"
            if !quotient! EQU 0 (
                goto :OPERATION_RETURN
            )
        )
    ) else if "!button[%%z]!"=="bksp" (
        rem [bksp] - Remove last char
        set "currentDisplay=!currentDisplay:~0,-1!"
        if "!currentDisplay!"=="" (
            set "currentDisplay=0"
        )
    ) else if !buttonLength[%%z]! EQU 3 (
        rem [A to B] - Change digits
        for %%x in ("!button[%%z]!") do (
            set "currentDisplay=!currentDisplay:%%~x!"
        )
    ) else (
        rem [*A] or [/A] - Multiply/Divide A
        set /A "currentDisplay=!currentDisplay!!button[%%z]!"
    )
)

:OPERATION_RETURN

endlocal & set "%3=%currentDisplay%"

goto :EOF

:RESULT

echo Result: %sum%

pause
