@echo off

setlocal enabledelayedexpansion

rem Both numbers need to be non-negative

set "num1=%~1"
set "num2=%~2"

call SplitNumber.bat "8" "!num1!" num1
call SplitNumber.bat "8" "!num2!" num2

set "index=0"
for %%a in (%num1%) do (
    set /A "index+=1"
    set "num1Array[!index!]=%%a"
)
set "num1Len=!index!"
set "index=0"
for %%a in (%num2%) do (
    set /A "index+=1"
    set "num2Array[!index!]=%%a"
)
set "num2Len=!index!"

if !num1Len! GTR !num2Len! (
    set "iterateLen=!num1Len!"
) else (
    set "iterateLen=!num2Len!"
)
set "increment=0"
set "result="
for /L %%i in (1, 1, %iterateLen%) do (
    set "resultTemp=!increment!"
    if %%i LEQ !num1Len! (
        set /A "resultTemp+=!num1Array[%%i]!"
    )
    if %%i LEQ !num2Len! (
        set /A "resultTemp+=!num2Array[%%i]!"
    )

    set /A "increment=!resultTemp!/100000000"
    if !increment! NEQ 0 (
        set /A "resultTemp-=100000000"
    )
    set "result=!result! !resultTemp!"
)

rem if "!result!"=="" (
rem     set "result= 0"
rem )
if !increment! NEQ 0 (
    set "result=!result! !increment!"
)

set "result=!result:~1!"

call MergeNumber.bat "8" "!result!" result

endlocal & set "%3=%result%"

exit /b
