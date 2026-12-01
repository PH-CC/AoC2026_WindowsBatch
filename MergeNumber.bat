@echo off

setlocal enableDelayedExpansion

rem Split the numbers from chunks (reversed order).
rem The number needs to be non-negative.

set "chunkSize=%~1"

set "num=%~2"

set "index=0"
for %%a in (%num%) do (
    set /A "index+=1"
    set "numArray[!index!]=%%a"
)
set "numLen=!index!"

set "result="
set /A "iterateLen=!numLen!-1"
for /L %%i in (1, 1, %iterateLen%) do (
    set "numDigit=!numArray[%%i]!"
    call StrLen.bat "!numDigit!" numDigitLength
    if !numDigitLength! LSS !chunkSize! (
        set "prefix="
        set /A "prefixCount=!chunkSize!-!numDigitLength!"
        for /L %%j in (1, 1, !prefixCount!) do (
            set "prefix=!prefix!0"
        )
        set "numDigit=!prefix!!numDigit!"
    )

    set "result=!numDigit!!result!"
)
set "result=!numArray[%numLen%]!!result!!"

endlocal & set "%3=%result%"

exit /b
