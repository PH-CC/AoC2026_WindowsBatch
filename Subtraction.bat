@echo off

setlocal enabledelayedexpansion

rem num1 - num2
rem Both numbers need to be non-negative

set "num1=%~1"
set "num2=%~2"

call CompareNumberSize.bat "!num1!" "!num2!" compareResult "-1"

call SplitNumber.bat "8" "!num1!" num1
call SplitNumber.bat "8" "!num2!" num2

if "!compareResult!"=="<" (
    set "swapNumber=1"
    set "temp=!num1!"
    set "num1=!num2!"
    set "num2=!temp!"
) else (
    set "swapNumber=0"
)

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

set "iterateLen=!num1Len!"
set "decrement=0"
set "result="
for /L %%i in (1, 1, %iterateLen%) do (
    set "resultTemp=!num1Array[%%i]!"
    if !resultTemp! LSS !decrement! (
        set /A "resultTemp+=100000000"
        set /A "resultTemp-=!decrement!"
        set "decrement=1"
    ) else (
        set /A "resultTemp-=!decrement!"
        set "decrement=0"
    )
    if %%i LEQ !num2Len! (
        if !resultTemp! LSS !num2Array[%%i]! (
            set /A "resultTemp+=100000000"
            set "decrement=1"
        )
        set /A "resultTemp-=!num2Array[%%i]!"
    )
    set "result=!result! !resultTemp!"
)

set "result=!result:~1!"
call MergeNumber.bat "8" "!result!" result

if "!swapNumber!"=="1" (
    set "resultSign=-"
) else (
    set "resultSign=+"
)

endlocal & set "%3=%result%" & set "%4=%resultSign%"

exit /b
