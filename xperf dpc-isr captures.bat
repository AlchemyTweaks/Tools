@echo off
setlocal enabledelayedexpansion

net session >nul 2>&1
if errorlevel 1 (
    echo [FAIL] Run this file as administrator.
    pause
    exit /b 1
)
where xperf >nul 2>&1
if errorlevel 1 (
    echo [FAIL] xperf was not found. Install the Windows Performance Toolkit from the Windows ADK.
    pause
    exit /b 1
)
cd /d "%~dp0"

echo Press a key when ready to start...
pause

echo .
echo Starting in 6 seconds...
for /L %%i in (6,-1,1) do (
    echo %%i
    timeout /t 1 >nul
)
echo 0
echo .


for /L %%n in (1,1,20) do (
    if exist drivers%%n.etl del drivers%%n.etl
    if exist report%%n.txt del report%%n.txt
)

REM
for /L %%n in (1,1,20) do (
    echo Starting measurement %%n...


    xperf -stop >nul 2>&1


    xperf -on base+interrupt+dpc -stackwalk Profile -BufferSize 1024 -MinBuffers 256 -MaxBuffers 256 -MaxFile 256 -FileMode Circular


    timeout /t 10 >nul


    xperf -stop -d drivers%%n.etl


    echo Creating report for measurement %%n...
    xperf -i drivers%%n.etl -o report%%n.txt -a dpcisr

    echo Measurement %%n complete.
    echo .
)

set /a ok=0
for /L %%n in (1,1,20) do (
    if exist report%%n.txt (set /a ok+=1) else echo [FAIL] report%%n.txt is missing
)
echo RESULT: !ok! of 20 reports written
pause
