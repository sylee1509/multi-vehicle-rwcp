@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "PRINT_OPTION=%~1"
if "%PRINT_OPTION%"=="" set "PRINT_OPTION=print_off"
set "FOUND_INSTANCE=0"

for %%F in ("%~dp0data\R-*-vehicle.txt") do (
    if exist "%%~fF" (
        set "INSTANCE_PREFIX=%%~nF"
        set "INSTANCE_PREFIX=!INSTANCE_PREFIX:-vehicle=!"
        if /I not "!INSTANCE_PREFIX:~-3!"=="-ht" (
            set "FOUND_INSTANCE=1"
            echo [RUN] !INSTANCE_PREFIX! without turn penalty
            call "%~dp0run_instance.bat" "!INSTANCE_PREFIX!" wo_tp "%PRINT_OPTION%"
            if errorlevel 1 exit /b 1
        )
    )
)

if "%FOUND_INSTANCE%"=="0" (
    echo No real-world homogeneous instance files were found in data.
    exit /b 1
)

echo Done. Check output files in data\output.
