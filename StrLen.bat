@echo off

setlocal enableDelayedExpansion

set "string=%~1"

set "length=0"

:LOOP

if "!string!"=="" (
    goto :DONE
)
set /A "length+=1"
set "string=!string:~1!"
goto :LOOP

:DONE

endlocal & set "%2=%length%"

exit /b
