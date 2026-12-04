@echo off

setlocal enableDelayedExpansion

set "magicString=1 2 3 4 5 6 7 8 9"
set "lookup[1]=1"
set "lookup[2]=1 2"
set "lookup[3]=1 3"
set "lookup[4]=1 2 4"
set "lookup[5]=1 5"
set "lookup[6]=1 2 3 6"
set "lookup[7]=1 7"
set "lookup[8]=1 2 4 8"
set "lookup[9]=1 3 9"

set "result=0"

for /F "usebackq delims=" %%A in ("Day4Input.txt") do (
    set "line=%%A"

    call StrLen.bat "!line!" length

    set /A "maxCharIdx=!length!-1"

    for /L %%i in (0, 1, !maxCharIdx!) do (
        set "currentChar=!line:~%%i,1!"

        set "possibleStepSize[%%i]=!magicString!"

        if not "!currentChar!"=="?" (
            set /A "startIdx=%%i+1"
            for /L %%j in (!startIdx!, 1, !maxCharIdx!) do (
                 set "nextChar=!line:~%%j,1!"
                 if not "!nextChar!"=="?" if not "!nextChar!"=="!currentChar!" (
                     set /A "stepSize=%%j-%%i"
                     for %%k in (!stepSize!) do (
                        for %%l in (!lookup[%%k]!) do (
                            set "possibleStepSize[%%i]=!possibleStepSize[%%i]:%%l=!"
                        )
                     )
                 )
             )
        )
    )

    set "allOK=0"
    set "minStepSize=!length!"
    for /L %%i in (1, 1, !length!) do (
        if !allOK! LEQ 0 (
            set "allOK=1"
            for /L %%j in (0, 1, !maxCharIdx!) do (
                set "anyOK=0"
                for %%k in (!possibleStepSize[%%j]!) do (
                    if %%k EQU %%i (
                        set "anyOK=1"
                    )
                )
                if !anyOK! LEQ 0 (
                    set "allOK=0"
                )
            )
            if !allOK! GEQ 1 (
                set "minStepSize=%%i"
            )
        )
    )

    set /A "result+=!minStepSize!"
)

echo Result: %result%

pause
