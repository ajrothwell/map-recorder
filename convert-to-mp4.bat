@echo off
echo WebM to MP4 Converter
echo.
echo Converting files...
echo.

for %%f in (%*) do (
    echo Converting: %%~nxf
    C:\Users\rothw\Tools\ffmpeg\bin\ffmpeg.exe -i "%%f" -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k "%%~nf.mp4"
    echo Done: %%~nf.mp4
    echo.
)

echo.
echo All files converted!
echo.
pause