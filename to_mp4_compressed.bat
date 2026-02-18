@echo off
setlocal enabledelayedexpansion

for %%A in (%*) do (
    set "file=%%~fA"
    set "name=%%~nA"
    set "output=%%~dpnA_compressed.mp4"

    echo Processing: !file!
    ffmpeg -i "!file!" -vcodec libx264 -crf 28 -preset slow -acodec aac -b:a 128k "!output!"
    echo Done: !output!
)

pause
