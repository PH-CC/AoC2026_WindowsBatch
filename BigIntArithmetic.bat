@echo off

setlocal enabledelayedexpansion

set "num1=%~1"
set "arithmetic=%~2"
set "num2=%~3"

if "!num1:~0,1!"=="-" (
    set "num1Sign=-"
    set "num1=!num1:~1!"
) else (
    set "num1Sign=+"
)
if "!num2:~0,1!"=="-" (
    set "num2Sign=-"
    set "num2=!num2:~1!"
) else (
    set "num2Sign=+"
)

if "!arithmetic!"=="+" (
    if "!num1Sign!"=="+" (
        if "!num2Sign!"=="+" (
            call Addition.bat "!num1!" "!num2!" result
            set "resultSign=+"
        ) else (
            call Subtraction.bat "!num1!" "!num2!" result resultSign
            if "!resultSign!"=="+" (
                set "resultSign=-"
            ) else (
                set "resultSign=+"
            )
        )
    ) else (
        if "!num2Sign!"=="+" (
            call Subtraction.bat "!num1!" "!num2!" result resultSign
            if "!resultSign!"=="+" (
                set "resultSign=-"
            ) else (
                set "resultSign=+"
            )
        ) else (
            call Addition.bat "!num1!" "!num2!" result
            set "resultSign=-"
        )
    )
) else if "!arithmetic!"=="-" (
    if "!num1Sign!"=="+" (
        if "!num2Sign!"=="+" (
            call Subtraction.bat "!num1!" "!num2!" result resultSign
        ) else (
            call Addition.bat "!num1!" "!num2!" result
            set "resultSign=+"
        )
    ) else (
        if "!num2Sign!"=="+" (
            call Addition.bat "!num1!" "!num2!" result
            set "resultSign=-"
        ) else (
            call Subtraction.bat "!num1!" "!num2!" result resultSign
            if "!resultSign!"=="+" (
                set "resultSign=-"
            ) else (
                set "resultSign=+"
            )
        )
    )
) else if "!arithmetic!"=="*" (
    call Multiplication.bat "!num1!" "!num2!" result
    set "resultSign="
)

if "!resultSign!"=="-" (
    set "result=-!result!"
)

endlocal & set "%4=%result%"

exit /b
