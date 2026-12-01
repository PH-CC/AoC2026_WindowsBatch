@echo off

setlocal enabledelayedexpansion

set "num1=%~1"
set "num2=%~2"
set "length=%~4"
rem length: Optional as -1. If == -1, no length check will be done.

set "num1=!num1: =!"
set "num2=!num2: =!"

if not "!num1:~0,1!"=="-" if "!num2:~0,1!"=="-" (
    set "result=>"
    goto :DONE
)
if "!num1:~0,1!"=="-" if not "!num2:~0,1!"=="-" (
    set "result=<"
    goto :DONE
)

set "signs=+"
if "!num1:~0,1!"=="-" (
    set "signs=-"
    set "num1=!num1:~1!"
    set "num2=!num2:~1!"
)

if "!length!"=="-1" (
    call StrLen.bat "!num1!" num1Length
    call StrLen.bat "!num2!" num2Length
    
    if !num1Length! NEQ !num2Length! (
        if !num1Length! GTR !num2Length! (
            set "result=>"
        ) else (
            set "result=<"
        )

        goto :DONE
    )
) else (
    set "num1Length=!length!"
)

set /A "iterateLength=!num1Length!-1"
for /L %%i in (0, 9, %iterateLength%) do (
    set "char1=!num1:~%%i,9!"
    set "char2=!num2:~%%i,9!"

    if !char1! NEQ !char2! (
        if !char1! GTR !char2! (
            set "result=>"
        ) else (
            set "result=<"
        )

        goto :DONE
    )
)

set "result=="

:DONE
if not "!result!"=="=" if "!signs!"=="-" (
    if "!result!"==">" (
        set "result=<"
    ) else (
        set "result=>"
    )
)

endlocal & set "%3=%result%"

exit /b
