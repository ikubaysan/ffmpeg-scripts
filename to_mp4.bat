@echo off
setlocal enabledelayedexpansion

for %%A in (%*) do (
set "file=%%A"
set "output=!file!.mp4"
ECHO !file!
ffmpeg -i !file! -c copy -copyts !output!
)

pause