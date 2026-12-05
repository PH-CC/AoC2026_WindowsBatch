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
set "repeatTimes=100"
set "existingDisplays[0][0]=0"
set "maxExistingDisplaysIdx=0"

for /L %%g in (1, 1, !repeatTimes!) do (
    echo %%g
    set "newExistingDisplaysIdx=0"
    set /A "existingDisplaysIdx=%%g-1"

    for /L %%f in (0, 1, !maxExistingDisplaysIdx!) do (
        for %%e in (!existingDisplaysIdx!) do (
            for %%h in (!existingDisplays[%%e][%%f]!) do (
                set "currentDisplay=%%h"

                if not defined skipResult[!currentDisplay!] (
                    for /L %%i in (0, 1, !nButtons!) do (
                    
                        set "newDisplay=!currentDisplay!"
                        
                        if not defined button[%%i] (
                            rem No button pressed
                            set "skipResult[!newDisplay!]=1"
                        ) else (
                            if !buttonLength[%%i]! EQU 1 (
                                rem [A] - Append A to the back
                                if !newDisplay! EQU 0 (
                                    set "newDisplay=!button[%%i]!"
                                ) else (
                                    set "newDisplay=!newDisplay!!button[%%i]!"
                                )
                            ) else if "!button[%%i]!"=="oct" (
                                rem [oct] - Convert dec to oct
                                if !newDisplay! NEQ 0 (
                                    set "quotient=!newDisplay!"
                                    set "newDisplay="
                                    for /L %%m in (0, 1, 5) do (
                                        if !quotient! NEQ 0 (
                                            set /A "remainder=!quotient! %% 8"
                                            set /A "quotient=!quotient! / 8"
                                            set "newDisplay=!remainder!!newDisplay!"
                                        )
                                    )
                                )
                            ) else if "!button[%%i]!"=="bksp" (
                                rem [bksp] - Remove last char
                                set "newDisplay=!newDisplay:~0,-1!"
                                if "!newDisplay!"=="" (
                                    set "newDisplay=0"
                                )
                            ) else if !buttonLength[%%i]! EQU 3 (
                                rem [A to B] - Change digits
                                for %%x in ("!button[%%i]!") do (
                                    set "newDisplay=!newDisplay:%%~x!"
                                )
                            ) else (
                                rem [*A] or [/A] - Multiply/Divide A
                                set /A "newDisplay=!newDisplay!!button[%%i]!"
                            )
        
                            if !newDisplay! EQU !newDisplay:~-4! (
                                rem Not exceed 4 digits
        
                                if not defined result[!newDisplay!] (
                                    set "result[!newDisplay!]=1"
                                    set /A "sum+=!newDisplay!"
        
                                    set "existingDisplays[%%g][!newExistingDisplaysIdx!]=!newDisplay!"
                                    set /A "newExistingDisplaysIdx+=1"
                                )
                            )
                        )
                    )
                )
            )
        )
    )

    if !newExistingDisplaysIdx! EQU 0 (
        goto :RESULT
    )

    set /A "maxExistingDisplaysIdx=!newExistingDisplaysIdx!-1"
)

:RESULT

echo Result: %sum%

pause
