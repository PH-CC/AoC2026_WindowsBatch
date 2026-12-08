@echo off

setlocal enableDelayedExpansion

set "lineIdx=0"
for /F "usebackq delims=" %%A in ("Day8Input.txt") do (
    set "line=%%A"
    if !lineIdx! EQU 0 (
        set "string=!line:Seed: =!"
    ) else if !lineIdx! EQU 1 (
        set "startPos=!line:Password start: =!"
    ) else (
        set "pwdLength=!line:Password length: =!"
    )
    set /A "lineIdx+=1"
)

call BigIntArithmetic.bat "!startPos!" "+" "100000000000000" startPos

set /A "pwdLengthMinus1=!pwdLength!-1"
call BigIntArithmetic.bat "!startPos!" "+" "!pwdLengthMinus1!" requiredMinLength

call StrLen.bat "!string!" currentLength

set "string=0!string!"

set "minCharPos=!startPos!"
set "maxCharPos=!requiredMinLength!"

:CHAR_LOOP

set "currentPos=!minCharPos!"
set "initialPos=!currentPos!"

:CHAR_LOOP_START

call :FIND_MIN_ROUND "!currentPos!" round roundLength
echo Pos: !currentPos! Round: !round! RoundLength: !roundLength!

call BigIntArithmetic.bat "!currentPos!" "-" "!roundLength!" intermediateResult1
call BigIntArithmetic.bat "!round!" "-" "!intermediateResult1!" currentPos

call CompareNumberSize.bat "!currentPos!" "!currentLength!" compareResult "-1"

if "!compareResult!"==">" (
    goto :CHAR_LOOP_START
)

for %%p in (!currentPos!) do (
    set "result=!result!!string:~%%p,1!"
    echo Pos !initialPos! mapped to pos !currentPos!
)

call BigIntArithmetic.bat "!initialPos!" "+" "1" initialPos
set "currentPos=!initialPos!"
call CompareNumberSize.bat "!initialPos!" "!maxCharPos!" comparePosResult "-1"
if "!comparePosResult!"==">" (
    goto :CHAR_LOOP_DONE
)
goto :CHAR_LOOP_START

:CHAR_LOOP_DONE

goto :RESULT


:FIND_MIN_ROUND

setlocal

set "valueToCheck=%~1"

set "lowerBound=0"

set "upperBound=!valueToCheck:~0,8!"
set "upperBound=!upperBound!0"

call CompareNumberSize.bat "!valueToCheck!" "!currentLength!" compareResult "-1"
if not "!compareResult!"==">" (
    set "finalRound=0"
    set "roundLength=!currentLength!"
    goto :FIND_MIN_ROUND_LOOP_END
)

:FIND_MIN_ROUND_LOOP_START

set /A "round=(!upperBound!+!lowerBound!)/2"

set /A "remainder=!round! %% 2"

if !remainder! EQU 0 (
    set /A "num1=!round!/2"
    set /A "num2=!round!+1"
) else (
    set /A "num1=!round!"
    set /A "num2=(!round!+1)/2"
)

call BigIntArithmetic.bat "!num1!" "*" "!num2!" product1
call BigIntArithmetic.bat "!product1!" "+" "!currentLength!" product1
call CompareNumberSize.bat "!product1!" "!valueToCheck!" compareResult1 "-1"

if "!compareResult1!"==">" (
    set "upperBound=!round!"
    goto :FIND_MIN_ROUND_LOOP_START
) else if "!compareResult1!"=="=" (
    set "finalRound=!round!"
    set "roundLength=!product1!"
    goto :FIND_MIN_ROUND_LOOP_END
)

if !remainder! EQU 0 (
    set /A "num1=!round!+1"
    set /A "num2=(!round!+2)/2"
) else (
    set /A "num1=(!round!+1)/2"
    set /A "num2=!round!+2"
)
call BigIntArithmetic.bat "!num1!" "*" "!num2!" product2
call BigIntArithmetic.bat "!product2!" "+" "!currentLength!" product2
call CompareNumberSize.bat "!product2!" "!valueToCheck!" compareResult2 "-1"

if "!compareResult2!"=="<" (
    set "lowerBound=!round!"
) else (
    set /A "finalRound=!round!+1"
    set "roundLength=!product2!"
    goto :FIND_MIN_ROUND_LOOP_END
)
goto :FIND_MIN_ROUND_LOOP_START

:FIND_MIN_ROUND_LOOP_END

endlocal & set "%~2=%finalRound%" & set "%~3=%roundLength%"

exit /b

:RESULT

echo Result: %result%

pause
