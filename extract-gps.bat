@echo off
echo INSV GPS Extractor
echo.
echo Extracting GPS data from INSV files...
echo.

for %%f in (%*) do (
    echo Processing: %%~nxf
    C:\Users\rothw\Tools\exiftool-13.42_64\exiftool.exe -ee -n -GPS* "%%f" > "%%~dpnf.txt"
    echo Checking file size...
    for %%a in ("%%~dpnf.txt") do set size=%%~za
    if %%size == 0 (
        echo No GPS data found, trying -ee3...
        C:\Users\rothw\Tools\exiftool-13.42_64\exiftool.exe -ee3 -n -GPS* "%%f" > "%%~dpnf.txt"
    )
    echo Created: %%~dpnf.txt
    echo.
)

echo.
echo All GPS data extracted!
echo.
pause