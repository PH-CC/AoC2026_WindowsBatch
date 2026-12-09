@echo off

setlocal enableDelayedExpansion

rem Set print time
set "printTime[|]=2"
set "printTime[-]=3"
set "printTime[F]=5"
set "printTime[7]=7"
set "printTime[L]=11"
set "printTime[J]=13"
set "printTime[rowPenalty]=1"
set "printTime[colPenalty]=1000"

set "lineIdx=0"
for /F "usebackq delims=" %%A in ("Day9Input.txt") do (
    set "line=%%A"
    if not defined nCol (
        call StrLen.bat "!line!" nCol
        set /A "maxColIdx=!nCol!-1"
    )
    for /L %%c in (0, 1, !maxColIdx!) do (
        set "grid[!lineIdx!][%%c]=!line:~%%c,1!"
    )
    set /A "lineIdx+=1"
)
set "nRow=!lineIdx!"
set /A "maxRowIdx=!nRow!-1"

rem Set grid / fill grid

set /A "maxRepeatTime=!nRow!*!nCol!"
for /L %%t in (0, 1, !maxRepeatTime!) do (
    set "changed=0"
    for /L %%r in (0, 1, !maxRowIdx!) do (
        for /L %%c in (0, 1, !maxColIdx!) do (
            set /A "aboveRow=%%r-1"
            set /A "belowRow=%%r+1"
            set /A "leftCol=%%c-1"
            set /A "rightCol=%%c+1"
            for %%i in (!aboveRow!) do for %%j in (!belowRow!) do for %%k in (!leftCol!) do for %%l in (!rightCol!) do (
                set "above=!grid[%%i][%%c]!"
                set "below=!grid[%%j][%%c]!"
                set "left=!grid[%%r][%%k]!"
                set "right=!grid[%%r][%%l]!"
                set "current=!grid[%%r][%%c]!"
            )

            if "!current!"=="." (
                set "currentPos="

                rem Current is F
                if not defined currentPos if not "!above!"=="7" if not "!above!"=="|" if not "!above!"=="F" if not "!above!"=="." (
                    if not "!left!"=="." if not "!left!"=="F" if not "!left!"=="-" if not "!left!"=="L" (
                        if not "!right!"=="L" if not "!right!"=="F" if not "!right!"=="|" if not "!right!"=="#" (
                            if not "!below!"=="7" if not "!below!"=="-" if not "!below!"=="F" if not "!below!"=="#" (
                                set "currentPos=F"
                            )
                        )
                    )
                )
                if not defined currentPos if not "!right!"=="L" if not "!right!"=="F" if not "!right!"=="|" if not "!right!"=="." if not "!right!"=="#" if not "!right!"=="" (
                    if not "!below!"=="F" if not "!below!"=="7" if not "!below!"=="-" if not "!below!"=="." if not "!below!"=="#" if not "!below!"=="" (
                        set "currentPos=F"
                    )
                )
    
                rem Current is 7
                if not defined currentPos if not "!above!"=="7" if not "!above!"=="|" if not "!above!"=="F" if not "!above!"=="." (
                    if not "!left!"=="|" if not "!left!"=="7" if not "!left!"=="J" if not "!left!"=="#" (
                        if not "!right!"=="." if not "!right!"=="7" if not "!right!"=="J" if not "!right!"=="-" (
                            if not "!below!"=="-" if not "!below!"=="F" if not "!below!"=="7" if not "!below!"=="#" (
                                set "currentPos=7"
                            )
                        )
                    )
                )
                if not defined currentPos if not "!left!"=="7" if not "!left!"=="J" if not "!left!"=="|" if not "!left!"=="." if not "!left!"=="#" if not "!left!"=="" (
                    if not "!below!"=="7" if not "!below!"=="F" if not "!below!"=="-" if not "!below!"=="." if not "!below!"=="#" if not "!below!"=="" (
                        set "currentPos=7"
                    )
                )
    
                rem Current is L
                if not defined currentPos if not "!above!"=="L" if not "!above!"=="-" if not "!above!"=="J" if not "!above!"=="#" (
                    if not "!left!"=="-" if not "!left!"=="F" if not "!left!"=="L" if not "!left!"=="." (
                        if not "!right!"=="L" if not "!right!"=="F" if not "!right!"=="|" if not "!right!"=="#" (
                            if not "!below!"=="|" if not "!below!"=="L" if not "!below!"=="J" if not "!below!"=="." (
                                set "currentPos=L"
                            )
                        )
                    )
                )
                if not defined currentPos if not "!right!"=="L" if not "!right!"=="F" if not "!right!"=="|" if not "!right!"=="." if not "!right!"=="#" if not "!right!"=="" (
                    if not "!above!"=="L" if not "!above!"=="J" if not "!above!"=="-" if not "!above!"=="." if not "!above!"=="#" if not "!above!"=="" (
                        set "currentPos=L"
                    )
                )
    
                rem Current is J
                if not defined currentPos if not "!above!"=="L" if not "!above!"=="-" if not "!above!"=="J" if not "!above!"=="#" (
                    if not "!left!"=="|" if not "!left!"=="J" if not "!left!"=="7" if not "!left!"=="#" (
                        if not "!right!"=="-" if not "!right!"=="J" if not "!right!"=="7" if not "!right!"=="." (
                            if not "!below!"=="|" if not "!below!"=="L" if not "!below!"=="J" if not "!below!"=="." (
                                set "currentPos=J"
                            )
                        )
                    )
                )
                if not defined currentPos if not "!left!"=="J" if not "!left!"=="7" if not "!left!"=="|" if not "!left!"=="." if not "!left!"=="#" if not "!left!"=="" (
                    if not "!above!"=="L" if not "!above!"=="J" if not "!above!"=="-" if not "!above!"=="." if not "!above!"=="#" if not "!above!"=="" (
                        set "currentPos=J"
                    )
                )

                rem Current is -
                if not defined currentPos if not "!above!"=="|" if not "!above!"=="." if not "!above!"=="F" if not "!above!"=="7" (
                    if not "!below!"=="|" if not "!below!"=="." if not "!below!"=="L" if not "!below!"=="J" (
                        set "currentPos=-"
                    )
                )
                if not defined currentPos if not "!left!"=="J" if not "!left!"=="7" if not "!left!"=="." if not "!left!"=="#" if not "!left!"=="|" if not "!left!"=="" (
                    if not "!right!"=="F" if not "!right!"=="L" if not "!right!"=="." if not "!right!"=="#" if not "!right!"=="|" if not "!right!"=="" (
                        set "currentPos=-"
                    )
                )
                if not defined currentPos if not "!above!"=="|" if not "!above!"=="7" if not "!above!"=="F" if not "!above!"=="." (
                    if not "!below!"=="|" if not "!below!"=="J" if not "!below!"=="L" if not "!below!"=="." (
                        set "okay=0"
                        if "!left!"=="L" set "okay=1"
                        if "!left!"=="F" set "okay=1"
                        if "!left!"=="-" set "okay=1"
                        if "!right!"=="J" set "okay=1"
                        if "!right!"=="7" set "okay=1"
                        if "!right!"=="-" set "okay=1"
                        if !okay! EQU 1 (
                            set "currentPos=-"
                        )
                    )
                )

                rem Current is |
                if not defined currentPos if not "!left!"=="-" if not "!left!"=="." if not "!left!"=="F" if not "!left!"=="L" (
                    if not "!right!"=="-" if not "!right!"=="." if not "!right!"=="7" if not "!right!"=="J" (
                        set "currentPos=|"
                    )
                )
                if not defined currentPos if not "!above!"=="L" if not "!above!"=="J" if not "!above!"=="." if not "!above!"=="#" if not "!above!"=="-" if not "!above!"=="" (
                    if not "!below!"=="F" if not "!below!"=="7" if not "!below!"=="." if not "!below!"=="#" if not "!below!"=="-" if not "!below!"=="" (
                        set "currentPos=|"
                    )
                )
                if not defined currentPos if not "!left!"=="-" if not "!left!"=="F" if not "!left!"=="L" if not "!left!"=="." (
                    if not "!right!"=="-" if not "!right!"=="J" if not "!right!"=="7" if not "!right!"=="." (
                        set "okay=0"
                        if "!above!"=="7" set "okay=1"
                        if "!above!"=="F" set "okay=1"
                        if "!above!"=="|" set "okay=1"
                        if "!below!"=="J" set "okay=1"
                        if "!below!"=="L" set "okay=1"
                        if "!below!"=="|" set "okay=1"
                        if !okay! EQU 1 (
                            set "currentPos=|"
                        )
                    )
                )

                if defined currentPos (
                    echo Repeat %%t Set %%r,%%c to !currentPos!
                    set "grid[%%r][%%c]=!currentPos!"
                    set "changed=1"
                )
            )
        )
    )

    if !changed! EQU 0 (
        goto :SET_GRID_LOOP_END
    )
)

:SET_GRID_LOOP_END

set "totalPrintTime=0"
for /L %%r in (0, 1, !maxRowIdx!) do (
    for /L %%c in (0, 1, !maxColIdx!) do (
        set "current=!grid[%%r][%%c]!" & echo %%r %%c
        if not "!current!"=="." if not "!current!"=="#" if not "!current!"=="-" if not "!current!"=="|" (
            for %%i in (!current!) do (
                set "basePrintTime=!printTime[%%i]!"
            )
            set /A "currentRowPenalty=%%r*!printTime[rowPenalty]!"
            set /A "currentColPenalty=%%c*!printTime[colPenalty]!"
            set /A "currentPenalty=1+!currentRowPenalty!+!currentColPenalty!"
            set /A "currentPrintTime=!basePrintTime!*!currentPenalty!"

            call BigIntArithmetic.bat "!totalPrintTime!" "+" "!currentPrintTime!" totalPrintTime
        )
    )
)

echo Result: %totalPrintTime%

pause
