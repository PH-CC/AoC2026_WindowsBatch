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
        echo Current position: %%i, %%j
        set /A "maxRowIdx2=%%i+%%j"
        for /L %%l in (%%i, 1, !maxRowIdx2!) do (
            for %%k in (!rows[%%l]!) do (
                if %%k GTR %%j (
                    set /A "compare=!maxRowIdx!+1-%%k+%%j-%%l+%%i"
                    if !compare! GEQ %%i (
                        set /A "hDistance=%%k-%%j"
                        set /A "vDistance=%%l-%%i"

                        set /A "rowToCheck1=%%i+!hDistance!"
                        set /A "colToCheck1=%%j-!vDistance!"
                        set /A "rowToCheck2=!rowToCheck1!+!vDistance!"
                        set /A "colToCheck2=!colToCheck1!+!hDistance!"
                        
                        if defined matrix[!rowToCheck1!][!colToCheck1!] (
                            if defined matrix[!rowToCheck2!][!colToCheck2!] (
                                rem Found a square
                                set /A "squareCount+=1"
                            )
                        )
                    )
                )
            )
        )
    )
)

echo Result: %squareCount%

pause
