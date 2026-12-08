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
        set "length=!line:Password length: =!"
    )
    set /A "lineIdx+=1"
)

call StrLen.bat "!string!" totalLength
set /A "requiredMinLength=!startPos!+!length!-1"
set "string=0!string!"

for /L %%r in (1, 1, 1000) do (
    if !totalLength! GEQ !requiredMinLength! (
        goto :EXPAND_STRING_LOOP_END
    )
    set /A "endCharIdx=%%r+%%r-1"
    for /L %%i in (!endCharIdx!, -1, %%r) do (
        set "string=!string!!string:~%%i,1!"
    )
    set /A "totalLength+=%%r"
)

:EXPAND_STRING_LOOP_END

for %%s in (!startPos!) do ( for %%l in (!length!) do (
    set "result=!string:~%%s,%%l!"
))

echo Result: %result%

pause
