@echo off

setlocal enableDelayedExpansion

mkdir "Day6Utils" 2>nul

set "minLightID=100000"
set "maxLightID=0"
set "nLights=0"
for /F "usebackq delims=" %%A in ("Day6Input.txt") do (
    for /F "tokens=1,2 delims=-" %%a in ("%%A") do (
        if %%a LSS !minLightID! (
            set "minLightID=%%a"
        )

        if not defined lightHasBeenCounted[%%a] (
            set "lightHasBeenCounted[%%a]=1"
            set /A "nLights+=1"
        )

        set "connectedLight=%%b"
        set "connectedLight=!connectedLight:,= !"
        for %%i in (!connectedLight!) do (
            if %%i GTR !maxLightID! (
                set "maxLightID=%%i"
            )

            if not defined lightHasBeenCounted[%%i] (
                set "lightHasBeenCounted[%%i]=1"
                set /A "nLights+=1"
            )

            set "connection[%%a]=!connection[%%a]!%%i "
            set "connection[%%i]=!connection[%%i]!%%a "
        )
    )
)

for /L %%a in (!minLightID!, 1, !maxLightID!) do (
    if defined connection[%%a] (
        set "count=0"
        for %%i in (!connection[%%a]!) do (
            set /A "count+=1"
        )
        if !count! EQU 2 (
            set "cornerLights=!cornerLights!%%a "
        )
    )
)

rem Find grid size (number of lights on each row/column)

for /L %%i in (1, 1, 500) do (
    set /A "quotient=!nLights!/%%i"
    set /A "remainder=!nLights! %% %%i"
    if !remainder! EQU 0 (
        if !quotient! EQU %%i (
            set "gridSize=%%i"
            goto :FIND_GRID_SIZE_LOOP_END
        )
    )
)

echo This is not a square grid...
goto :EOF

:FIND_GRID_SIZE_LOOP_END

rem Find lights on the diagonal, starting from each corner

for %%c in (!cornerLights!) do (
    set "searchedLights[%%c][%%c]=1"
    set "lightsFound=%%c"
    for /L %%h in (2, 1, !gridSize!) do (
        set "newLightsFound="
        for %%i in (!lightsFound!) do (
            for %%j in (!connection[%%i]!) do (
                if not defined searchedLights[%%c][%%j] (
                    set "newLightsFound=!newLightsFound!%%j "
                    set "searchedLights[%%c][%%j]=1"
                )
            )
        )
        set "lightsFound=!newLightsFound!"
    )
    
    break>"Day6Utils/Q1Corner%%cFoundLights.txt"

    for %%j in (!lightsFound!) do (
        set "lightID=00000%%j"
        echo !lightID:~-5!>>"Day6Utils/Q1Corner%%cFoundLights.txt"
    )

    sort "Day6Utils/Q1Corner%%cFoundLights.txt" /o "Day6Utils/Q1Corner%%cFoundLightsSorted.txt"

    set "rowIdx=0"
    for /F "usebackq delims=" %%A in ("Day6Utils/Q1Corner%%cFoundLightsSorted.txt") do (
        set "lightsFound[%%c]=!lightsFound[%%c]!%%A "
        set "lightsFound[%%c][!rowIdx!]=%%A"
        set /A "rowIdx+=1"
    )
)

rem Find the two diagonals

set "lightsFound="
for %%c in (!cornerLights!) do (
    if "!lightsFound!"=="" (
        set "lightsFound=!lightsFound[%%c]!"
        set "corner1=%%c"
    ) else (
        if not "!lightsFound!"=="!lightsFound[%%c]!" (
            set "corner2=%%c"
            goto :FIND_OPPOSITE_CORNER_LOOP_END
        )
    )
)

:FIND_OPPOSITE_CORNER_LOOP_END

echo !corner1! !corner2!

rem Find the centre light. The light on both diagonals is the centre light.

:FIND_CENTRE_LIGHT_LOOP_START
set "idx1=0"
set "idx2=0"

:FIND_CENTRE_LIGHT_LOOP_NEXT
for %%c in (!corner1!) do ( for %%i in (!idx1!) do (
    set "lightID1=!lightsFound[%%c][%%i]!"
))
for %%c in (!corner2!) do ( for %%i in (!idx2!) do (
    set "lightID2=!lightsFound[%%c][%%i]!"
))

if !lightID1! EQU !lightID2! (
    set "result=!lightID1!"
    goto :FIND_CENTRE_LIGHT_LOOP_END
) else if !lightID1! LSS !lightID2! (
    set /A "idx1+=1"
) else (
    set /A "idx2+=1"
)

goto :FIND_CENTRE_LIGHT_LOOP_NEXT

:FIND_CENTRE_LIGHT_LOOP_END

echo Result: %result%

pause
