@echo off

setlocal enableDelayedExpansion

set "acc=2026"
for /F "usebackq delims=" %%A in ("Day11Input.txt") do (
    set "line=%%A"

    set "doCalc=0"

    set "idx=0"
    for %%i in (!line!) do (
        if !idx! EQU 1 (
            if "%%i"=="acc" (
                set "operand1=!acc!"
            ) else (
                set "operand1=%%i"
            )
        ) else if !idx! EQU 2 (
            set "operator=%%i"
        ) else if !idx! EQU 3 (
            if "%%i"=="acc" (
                set "operand2=!acc!"
            ) else (
                set "operand2=%%i"
            )
        ) else if !idx! EQU 6 (
            set "compare=%%i"
        ) else if !idx! EQU 7 (
            set "compareValue=%%i"
        )
        set /A "idx+=1"
    )

    if not "!line:if=!"=="!line!" (
        rem Have conditions
        call CompareNumberSize.bat "!acc!" "!compareValue!" compareResult "-1"
        echo Comparing !acc! and !compareValue!. Result: !compareResult!. Required: !compare!
        if "!compareResult!"=="!compare!" (
            set "doCalc=1"
        )
    ) else (
        set "doCalc=1"
    )

    if !doCalc! EQU 1 (
        call BigIntArithmetic.bat "!operand1!" "!operator!" "!operand2!" acc
        echo Calculating !operand1! !operator! !operand2!. Result: !acc!
    )
)

echo Result: %acc%

pause
