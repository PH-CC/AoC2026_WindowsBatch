@echo off

setlocal enableDelayedExpansion

set "result=0"

set "lineIdx=0"
set "linePartIdx=0"
set "totalLength=0"
for /F "usebackq delims=" %%A in ("Day4Input.txt") do (
    for %%z in (!linePartIdx!) do (
        set "line[!linePartIdx!]=!line[%%z]!%%A"
    )
    set /A "lineIdx+=1"
    set /A "remainder=!lineIdx! %% 200"
    if !remainder! EQU 0 (
        for %%z in (!linePartIdx!) do (
            call StrLen.bat "!line[%%z]!" length
            set "lineLength[!linePartIdx!]=!length!"
            set /A "maxCharIdx[!linePartIdx!]=!length!-1"
            set /A "totalLength+=!lineLength[%%z]!"
        )
        set /A "linePartIdx+=1"
    )
)
for %%z in (!linePartIdx!) do (
    call StrLen.bat "!line[%%z]!" length
    set "lineLength[!linePartIdx!]=!length!"
    set /A "maxCharIdx[!linePartIdx!]=!length!-1"
    set /A "totalLength+=!lineLength[%%z]!"
)

set /A "maxPartIdx=!linePartIdx!"

rem Step size == Slot length

:STEP_SIZE_LOOP_START
set "stepSize=0"

:STEP_SIZE_LOOP_NEXT
set /A "stepSize+=1"
echo !stepSize!

if !stepSize! GTR !totalLength! (
    goto :STEP_SIZE_LOOP_END
)

rem Initialise slot
set "pendingLength=!stepSize!"
set "slot="
for /L %%i in (0, 1, !maxPartIdx!) do (
    if not "!line[%%i]!"=="" (
        for %%a in (!pendingLength!) do (
            set "slot=!slot!!line[%%i]:~0,%%a!"
        )
    )
    if !lineLength[%%i]! LSS !pendingLength! (
        set /A "pendingLength-=!lineLength[%%i]!"
    ) else (
        set "pendingLength=0"
    )
)

rem Move and compare slot
set /A "maxCharIdx=!stepSize!-1"
set /A "repeatTimes=!totalLength!/!stepSize!"
for /L %%i in (1, 1, !repeatTimes!) do (
    set /A "startIdx=%%i*!stepSize!"

    for /L %%j in (0, 1, !maxCharIdx!) do (
        set "currentSlotChar=!slot:~%%j,1!"
        set /A "currentGlobalIdx=!startIdx!+%%j"
        set "passedGlobalIdx=-1"
        set "lineCharFound=0"
        for /L %%k in (0, 1, !maxPartIdx!) do (
            if !lineCharFound! LEQ 0 (
                set /A "maxPassedGlobalIdx=!passedGlobalIdx!+!lineLength[%%k]!"
                if !maxPassedGlobalIdx! GEQ !currentGlobalIdx! (
                    set /A "currentLineIdx=!currentGlobalIdx!-!passedGlobalIdx!-1"
                    for %%a in (!currentLineIdx!) do (
                        set "currentLineChar=!line[%%k]:~%%a,1!"
                    )
                    set "lineCharFound=1"

                    if "!currentLineChar!"=="" (
                        rem Done for this repeat
                    ) else if "!currentLineChar!"=="?" (
                        rem Do nothing
                    ) else if "!currentSlotChar!"=="?" (
                        set /A "nextStartIdx=%%j+1"
                        for %%a in (!nextStartIdx!) do (
                            set "slot=!slot:~0,%%j!!currentLineChar!!slot:~%%a,100000!"
                        )
                    ) else if not "!currentSlotChar!"=="!currentLineChar!" (
                        goto :STEP_SIZE_LOOP_NEXT
                    )
                ) else (
                    set "passedGlobalIdx=!maxPassedGlobalIdx!"
                )
            )
        )
    )
)

:STEP_SIZE_LOOP_END

echo Result: %stepSize%

pause
