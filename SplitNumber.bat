@echo off

setlocal enabledelayedexpansion

rem Split the numbers into chunks (reversed order).
rem The number needs to be non-negative.

set "chunkSize=%~1" 

set "num=%~2"

set "result="
set "remainingNum=!num!"

:SPLIT_LOOP

set "chunk=!remainingNum:~-%chunkSize%,%chunkSize%!"

:REMOVE_ZERO_LOOP
if "!chunk:~0,1!"=="0" (
    set "chunk=!chunk:~1!"
    goto :REMOVE_ZERO_LOOP
)

if "!chunk!"=="" (
    set "chunk=0"
)

set "result=!result! !chunk!"

set "remainingNum=!remainingNum:~0,-%chunkSize%!"
if "!remainingNum!"=="" (
    goto :DONE
)

goto :SPLIT_LOOP

:DONE

set "result=!result:~1!"

endlocal & set "%3=%result%"

exit /b
