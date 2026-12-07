@echo off

setlocal enableDelayedExpansion

set "setPos[3]=x"
set "setPos[4]=y"
set "relPos[2]=xDiff"
set "relPos[3]=yDiff"
set "relPos[5]=ref"
set "betwPos[3]=ref1"
set "betwPos[5]=ref2"

for /F "usebackq delims=" %%A in ("Day7Input.txt") do (
    set "line=%%A"

    if not "!line:is at=!"=="!line!" (
        set "type=setPos"
    ) else if not "!line:from=!"=="!line!" (
        set "type=relPos"
    ) else (
        set "type=betwPos"
    )

    set "iterIdx=0"
    for %%i in (!line!) do (
        if !iterIdx! EQU 0 (
            set "currentPosition=%%i"
            set "position[!currentPosition!][type]=!type!"
        ) else if defined !type![!iterIdx!] (
            for %%z in (!type!) do ( for %%y in (!iterIdx!) do (
                set "position[!currentPosition!][!%%z[%%y]!]=%%i"
            ))
        )
        set /A "iterIdx+=1"
    )
)

call :FIND_POSITION "SHOVEL" xPos yPos

set "result=%xPos%,%yPos%"

echo Result: %result%

endlocal

pause

goto :EOF

:FIND_POSITION

setlocal

set "queryPos=%~1"

for %%z in (!queryPos!) do (
    set "type=!position[%%z][type]!"
    
    if "!type!"=="setPos" (
        set "xPos=!position[%%z][x]!"
        set "yPos=!position[%%z][y]!"
    ) else if "!type!"=="relPos" (
        call :FIND_POSITION "!position[%%z][ref]!" refXPos refYPos
        set /A "xPos=!refXPos!!position[%%z][xDiff]!"
        set /A "yPos=!refYPos!!position[%%z][yDiff]!"
    ) else (
        call :FIND_POSITION "!position[%%z][ref1]!" refXPos1 refYPos1
        call :FIND_POSITION "!position[%%z][ref2]!" refXPos2 refYPos2
        set /A "xPos=(!refXPos1!+!refXPos2!)/2"
        set /A "yPos=(!refYPos1!+!refYPos2!)/2"
    )
)

endlocal & (
    if not "%~2"=="" set "%~2=%xPos%"
    if not "%~3"=="" set "%~3=%yPos%"
)
exit /b
