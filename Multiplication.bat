@echo off

setlocal enableDelayedExpansion

set "num1=%~1"
set "num2=%~2"

set "num1Sign=!num1:~0,1!"
set "num2Sign=!num2:~0,1!"

set "num1SignDigit=0"
set "num2SignDigit=0"
if "!num1Sign!"=="-" (
    set "num1=!num1:~1!"
    set "num1SignDigit=1"
)
if "!num2Sign!"=="-" (
    set "num2=!num2:~1!"
    set "num2SignDigit=1"
)

set /A "resultSignDigit=!num1SignDigit!+!num2SignDigit!"
if !resultSignDigit! EQU 1 (
    set "resultSign=-"
) else (
    set "resultSign="
)

call SplitNumber.bat "4" "!num1!" num1
call SplitNumber.bat "4" "!num2!" num2

set "index=0"
for %%a in (%num1%) do (
    set "num1Array[!index!]=%%a"
    set /A "index+=1"
)
set "num1Len=!index!"

set "index=0"
for %%a in (%num2%) do (
    set "num2Array[!index!]=%%a"
    set /A "index+=1"
)
set "num2Len=!index!"

set /A "maxLen=!num1Len!+!num2Len!-1"

rem Long multiplication

set "carry=0"
set "result="
for /L %%i in (0, 1, !maxLen!) do (
    set "currIdxProduct=0"

    set /A "startIdx=%%i-!num2Len!+1"
    if !startIdx! LSS 0 set "startIdx=0"

    set "endIdx=%%i"
    if !endidx! GEQ !num1Len! set /A "endIdx=num1Len-1"

    for /L %%j in (!startIdx!, 1, !endidx!) do (
        set "num1ToMultiply=!num1Array[%%j]!"

        set /A "num2CurrIdx=%%i-%%j"

        for %%x in (!num2CurrIdx!) do set "num2ToMultiply=!num2Array[%%x]!"

        set /A "currProduct=num1ToMultiply*num2ToMultiply"

        set /A "currIdxProduct+=!currProduct!"
    )

    set /A "currIdxProduct+=!carry!"

    if !currIdxProduct! GEQ 10000 (
        set "carry=!currIdxProduct:~0,-4!"
        set "currIdxProduct=!currIdxProduct:~-4,4!"
    ) else (
        set "carry=0"
    )

    set "result=!result! !currIdxProduct!"
)

call MergeNumber.bat "4" "!result:~1!" result

if not "!result!"=="0" (
    set "result=!resultSign!!result!"
)

endlocal & set "%3=%result%"

exit /b
