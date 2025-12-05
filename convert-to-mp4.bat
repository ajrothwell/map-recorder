@echo off
echo WebM to MP4 Converter
echo.

REM Check if ffmpeg exists
if not exist "C:\Users\rothw\Tools\ffmpeg\bin\ffmpeg.exe" (
    echo ERROR: ffmpeg.exe not found at C:\Users\rothw\Tools\ffmpeg\bin\ffmpeg.exe
    echo.
    echo Please make sure ffmpeg is installed in the correct location.
    echo Download from: https://ffmpeg.org/
    echo.
    pause
    exit /b 1
)

echo Converting files...
echo.

for %%f in (%*) do (
    echo Converting: %%~nxf
    C:\Users\rothw\Tools\ffmpeg\bin\ffmpeg.exe -i "%%f" -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 192k "%%~nf.mp4"

    if errorlevel 1 (
        echo ERROR: Failed to convert %%~nxf
        echo.
    ) else (
        if exist "%%~nf.mp4" (
            echo SUCCESS: Created %%~nf.mp4
            echo.
        ) else (
            echo ERROR: %%~nf.mp4 was not created
            echo.
        )
    )
)

echo.
echo Conversion process complete.
echo.
pause