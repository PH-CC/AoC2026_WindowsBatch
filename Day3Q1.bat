@echo off

setlocal enableDelayedExpansion

set "rowIdx=0"
set "nCol=-1"
for /F "usebackq delims=" %%A in ("Day3Input.txt") do (
    set "line=%%A"

    if !nCol! LSS 0 (
        call StrLen.bat "!line!" nCol
        set /A "maxColIdx=!nCol!-1"
    )

    set "colIdx=0"

    set "currentRow="
    for /L  %%i in (0, 1, !maxColIdx!) do (
        if "!line:~%%i,1!"=="#" (
            set "currentRow=!currentRow!!colIdx! "
            set "matrix[!rowIdx!][!colIdx!]=1"
        )
        set /A "colIdx+=1"
    )

    set "rows[!rowIdx!]=!currentRow!"
    set /A "rowIdx+=1"
)

set /A "maxRowIdx=!rowIdx!-1"

set "rowIdx=0"
set "squareCount=0"

for /L %%i in (0, 1, !maxRowIdx!) do (
    for %%j in (!rows[%%i]!) do (
        for %%k in (!rows[%%i]!) do (
            echo %%i %%j %%k
            if %%k GTR %%j (
                set /A "distance=%%k-%%j"
                set /A "rowToCheck=%%i+!distance!"
                if defined matrix[!rowToCheck!][%%j] (
                    if defined matrix[!rowToCheck!][%%k] (
                        rem Found a square
                        set /A "squareCount+=1"
                    )
                )
            )
        )
    )
)

echo Result: %squareCount%

pause
