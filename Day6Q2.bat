@echo off

setlocal enableDelayedExpansion

set "targetLightID=2026"
set "lightPos[1][row]=47"
set "lightPos[1][col]=30"
set "lightPos[2][row]=29"
set "lightPos[2][col]=59"
set "lightPos[3][row]=56"
set "lightPos[3][col]=35"

rem set "targetLightID=7"
rem set "lightPos[1][row]=11"
rem set "lightPos[1][col]=20"
rem set "lightPos[2][row]=10"
rem set "lightPos[2][col]=22"
rem set "lightPos[3][row]=12"
rem set "lightPos[3][col]=20"

mkdir "Day6Utils" 2>nul

if "!input!"=="" (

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
    
)

:FIND_GRID_SIZE_LOOP_END

rem Find orthogonal distances from light 2026 to lights 1, 2, 3

set "searchedLights[!targetLightID!]=1"
set "lightsFound=!targetLightID!"
set "nFoundDistances=0"
set /A "maxIterIdx=!gridSize!*2"
for /L %%d in (1, 1, !maxIterIdx!) do (
    set "newLightsFound="

    for %%i in (!lightsFound!) do (
        for %%j in (!connection[%%i]!) do (
            if not defined searchedLights[%%j] (
                set "newLightsFound=!newLightsFound!%%j "
                set "searchedLights[%%j]=1"
                if %%j LEQ 3 (
                    set "distanceTo[%%j]=%%d"
                    set /A "nFoundDistances+=1"
                )
            )
        )
    )
    set "lightsFound=!newLightsFound!"

    if !nFoundDistances! GEQ 3 (
        goto :FIND_DISTANCE_LOOP_END
    )
)

echo Not all three distances found...
goto :EOF

:FIND_DISTANCE_LOOP_END

rem Find the list of possible positions according to distances to each of lights 1, 2, 3

for %%l in (1 2 3) do (
    set "distance=!distanceTo[%%l]!"
    echo %%l !distance!
    
    set "rowPos=!lightPos[%%l][row]!"
    set "colPos=!lightPos[%%l][col]!"

    set "sortFilename=Day6Utils/Q2Light%%lPossiblePositions.txt"
    break>"!sortFilename!"

    for /L %%r in (0, 1, !distance!) do (
        set "rowDiff=%%r"
        set /A "colDiff=!distance!-%%r"

        set /A "possibleRowPosPos=!rowPos!+!rowDiff!"
        set /A "possibleRowPosNeg=!rowPos!-!rowDiff!"
        set /A "possibleColPosPos=!colPos!+!colDiff!"
        set /A "possibleColPosNeg=!colPos!-!colDiff!"

        if !possibleRowPosPos! LSS 0 (
            set "possibleRowPosPos=0"
        )
        if !possibleRowPosNeg! LSS 0 (
            set "possibleRowPosNeg=0"
        )
        if !possibleColPosPos! LSS 0 (
            set "possibleColPosPos=0"
        )
        if !possibleColPosNeg! LSS 0 (
            set "possibleColPosNeg=0"
        )

        set "possibleRowPosPos=00000!possibleRowPosPos!"
        set "possibleRowPosNeg=00000!possibleRowPosNeg!"
        set "possibleColPosPos=00000!possibleColPosPos!"
        set "possibleColPosNeg=00000!possibleColPosNeg!"

        set "possibleRowPosPos=!possibleRowPosPos:~-5!"
        set "possibleRowPosNeg=!possibleRowPosNeg:~-5!"
        set "possibleColPosPos=!possibleColPosPos:~-5!"
        set "possibleColPosNeg=!possibleColPosNeg:~-5!"

        if !possibleRowPosPos! GTR 0 (
            if !possibleColPosPos! GTR 0 (
                echo !possibleRowPosPos!,!possibleColPosPos!>>"!sortFilename!"
            )
            if !possibleColPosNeg! GTR 0 (
                echo !possibleRowPosPos!,!possibleColPosNeg!>>"!sortFilename!"
            )
        )
        if !possibleRowPosNeg! GTR 0 (
            if !possibleColPosPos! GTR 0 (
                echo !possibleRowPosNeg!,!possibleColPosPos!>>"!sortFilename!"
            )
            if !possibleColPosNeg! GTR 0 (
                echo !possibleRowPosNeg!,!possibleColPosNeg!>>"!sortFilename!"
            )
        )
    )

    sort "!sortFilename!" /o "Day6Utils/Q2Light%%lPossiblePositionsSorted.txt"

    set "rowIdx=0"
    for /F "usebackq tokens=1,2 delims=," %%A in ("Day6Utils/Q2Light%%lPossiblePositionsSorted.txt") do (
        set "row=%%A"
        set "col=%%B"
        set "row=!row:0000=!"
        set "row=!row:000=!"
        set "row=!row:00=!"
        if "!row:~0,1!"=="0" (
            set "row=!row:~1!"
        )
        set "col=!col:0000=!"
        set "col=!col:000=!"
        set "col=!col:00=!"
        if "!col:~0,1!"=="0" (
            set "col=!col:~1!"
        )

        set "possiblePos[%%l][!rowIdx!][row]=!row!"
        set "possiblePos[%%l][!rowIdx!][col]=!col!"
        set /A "rowIdx+=1"
    )
)

rem Find the positions that appears in all three possiblePos lists
rem Note: The result is a line segment of multiple positions, so need to filter it further

:FIND_POSITION_LOOP_START

set "idx[1]=0"
set "idx[2]=0"
set "idx[3]=0"
set "currentRow=0"

:FIND_POSITION_LOOP_NEXT

set "allGood=1"
for /L %%l in (1, 1, 3) do (
    for %%r in (!idx[%%l]!) do (
        set "possiblePosRow[%%l]=!possiblePos[%%l][%%r][row]!"
        set "possiblePosCol[%%l]=!possiblePos[%%l][%%r][col]!"
    )
    if "!possiblePosRow[%%l]!"=="" (
        goto :FIND_POSITION_LOOP_END
    )
    if !possiblePosRow[%%l]! GTR !currentRow! (
        set "currentRow=!possiblePosRow[%%l]!"
        set "allGood=0"
    ) else if !possiblePosRow[%%l]! LSS !currentRow! (
        set /A "idx[%%l]+=1"
        goto :FIND_POSITION_LOOP_NEXT
    )
)

if !allGood! EQU 0 (
    goto :FIND_POSITION_LOOP_NEXT
)

if !possiblePosCol[1]! EQU !possiblePosCol[2]! (
    if !possiblePosCol[2]! EQU !possiblePosCol[3]! (
        rem Found the position
        set "positionList=!positionList!!possiblePosRow[1]!-!possiblePosCol[1]! "
        set /A "idx[1]+=1"
        set /A "idx[2]+=1"
        set /A "idx[3]+=1"
    ) else if !possiblePosCol[2]! GTR !possiblePosCol[3]! (
        set /A "idx[3]+=1"
        rem echo idx[3]+=1
    ) else (
        set /A "idx[1]+=1"
        set /A "idx[2]+=1"
        rem echo idx[1,2]+=1
    )
) else if !possiblePosCol[1]! GTR !possiblePosCol[2]! (
    set /A "idx[2]+=1"
    rem echo idx[2]+=1
) else if !possiblePosCol[1]! LSS !possiblePosCol[2]! (
    set /A "idx[1]+=1"
    rem echo idx[1]+=1
)
goto :FIND_POSITION_LOOP_NEXT

:FIND_POSITION_LOOP_END

echo !positionList!

rem Count possible positions

set "nPossiblePositions=0"
for %%i in (!positionList!) do (
    set /A "nPossiblePositions+=1"
)

rem Find reference positions to determine the final exact target position

for /L %%a in (1, 1, 3) do (
    set /A "remainder=!distanceTo[%%a]! %% 2"
    if !remainder! EQU 0 (
        set /A "maxIterIdx=!distanceTo[%%a]! / 2"
        set "startLightIdx=%%a"
        
        set "lightsFound=!startLightIdx!"
        set "checkedLights[!startLightIdx!]=1"
        for /L %%i in (1, 1, !maxIterIdx!) do (
            set "newLightsFound="
            for %%j in (!lightsFound!) do (
                set "connectedLights="
                set "checkedLights[%%j]=1"
                for %%k in (!connection[%%j]!) do (
                    if not defined checkedLights[%%a][%%k] (
                        set "checkedLights[%%a][%%k]=1"
                        set "connectedLights=!connectedLights!%%k "
                    )
                )
                rem echo %%i, %%j - ConnectedLights !connectedLights!
                for %%k in (!connectedLights!) do (
                    rem echo %%i, %%j, %%k - Connections !connection[%%k]!
                    for %%l in (!connection[%%k]!) do (
                        if not defined checkedLights[%%a][%%l] (
                            if not defined checkedCounts[%%i][%%j][%%l] (
                                set "checkedCounts[%%i][%%j][%%l]=1"
                            ) else (
                                set "newLightsFound=!newLightsFound!%%l "
                                rem echo Added: %%i %%j %%k %%l
                            )
                        )
                    )
                )
            )
            set "lightsFound=!newLightsFound!"
            rem echo NewLightsFound: !newLightsFound!
        )
        
        rem Find distance between lightsFound and the target light
        set "lightsFound2=!lightsFound!"
        set /A "maxDistanceAllowed=!nPossiblePositions!*2"
        for %%i in (!lightsFound2!) do (
            set "searchedLights2[%%a][%%i]=1"
            set "lightsFound=%%i"
            set "nFoundDistances=0"
            for /L %%d in (1, 1, !maxDistanceAllowed!) do (
                set "newLightsFound="
            
                for %%k in (!lightsFound!) do (
                    for %%j in (!connection[%%k]!) do (
                        if not defined searchedLights2[%%a][%%j] (
                            set "newLightsFound=!newLightsFound!%%j "
                            set "searchedLights2[%%a][%%j]=1"
                            if %%j EQU !targetLightID! (
                                set "finalDistances=!finalDistances!%%a-%%i-%%d "
                            )
                        )
                    )
                )
                set "lightsFound=!newLightsFound!"
            )
        )
    )
)

echo !finalDistances!

rem Find final positions

for %%i in (!finalDistances!) do (
    for /F "tokens=1,2,3 delims=-" %%a in ("%%i") do (
        set "knownLight=%%a"
        set /A "distance=%%c/2"
    )

    rem Find the position of the reference light by shortest Euclidean distance

    set "minEuclideanDistance=10000000"
    set "referencePositionIdx=0"
    for %%j in (!positionList!) do (
        for /F "tokens=1,2 delims=-" %%a in ("%%j") do (
            set "referenceRow=%%a"
            set "referenceCol=%%b"
        )

        for %%z in (!knownLight!) do (
            set /A "euclideanDistance=(!referenceRow!-!lightPos[%%z][row]!)*(!referenceRow!-!lightPos[%%z][row]!)+(!referenceCol!-!lightPos[%%z][col]!)*(!referenceCol!-!lightPos[%%z][col]!)"
        )
        if !euclideanDistance! LSS !minEuclideanDistance! (
            set "minEuclideanDistance=!euclideanDistance!"
            set "refPoint[row]=!referenceRow!"
            set "refPoint[col]=!referenceCol!"
            set "refPoint[distance]=!distance!"
            set "refPoint[idx]=!referencePositionIdx!"
        )
        set /A "referencePositionIdx+=1"
    )

    set /A "targetIdx1=!refPoint[idx]!+!refPoint[distance]!"
    set /A "targetIdx2=!refPoint[idx]!-!refPoint[distance]!"

    set "refPointIdxs=!refPointIdxs!!targetIdx1! !targetIdx2! "
)
echo !refPointIdxs!

for %%i in (!refPointIdxs!) do (
    set "metOnce=0"
    for %%j in (!refPointIdxs!) do (
        if %%i EQU %%j (
            if !metOnce! EQU 0 (
                set "metOnce=1"
            ) else (
                set "targetPointIdx=%%i"
                goto :FIND_TARGET_POSITION_IDX_LOOP_END
            )
        )
    )
)

:FIND_TARGET_POSITION_IDX_LOOP_END

echo !targetPointIdx!

set "positionIdx=0"
for %%i in (!positionList!) do (
    if !positionIdx! EQU !targetPointIdx! (
        set "result=%%i"
        set "result=!result:-=,!"
    )
    set /A "positionIdx+=1"
)

echo Result: %result%

pause
