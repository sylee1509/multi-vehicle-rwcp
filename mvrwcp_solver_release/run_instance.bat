@echo off
setlocal EnableExtensions

set "INSTANCE_PREFIX=%~1"
set "TURN_MODE=%~2"
set "PRINT_OPTION=%~3"

if "%INSTANCE_PREFIX%"=="" (
    echo Usage: run_instance.bat INSTANCE_PREFIX [tp^|wo_tp] [print_on^|print_off]
    echo Example with turn penalty:    run_instance.bat R-A-a-ht tp print_off
    echo Example without turn penalty: run_instance.bat R-A-a wo_tp print_off
    exit /b 1
)
if "%TURN_MODE%"=="" set "TURN_MODE=tp"
if "%PRINT_OPTION%"=="" set "PRINT_OPTION=print_off"

set "PROBLEM_FILE=problem_params.txt"
if /I "%TURN_MODE%"=="wo_tp" set "PROBLEM_FILE=problem_params_wo_TP.txt"
if /I not "%TURN_MODE%"=="tp" if /I not "%TURN_MODE%"=="wo_tp" (
    echo TURN_MODE must be either tp or wo_tp.
    exit /b 1
)

set "EXE_PATH=%~dp0solver.exe"
if not exist "%EXE_PATH%" (
    echo Solver executable was not found.
    echo Make sure solver.exe is located in this folder.
    exit /b 1
)

set "RUN_DIR=%~dp0_run_workdir"
if not exist "%RUN_DIR%" mkdir "%RUN_DIR%"
if not exist "%~dp0data\output" mkdir "%~dp0data\output"
if not exist "%~dp0gurobi" mkdir "%~dp0gurobi"

pushd "%RUN_DIR%"
"%EXE_PATH%" "%PROBLEM_FILE%" "algorithm_params_hgpm.txt" "%INSTANCE_PREFIX%" "%PRINT_OPTION%"
set "EXIT_CODE=%ERRORLEVEL%"
popd

if "%EXIT_CODE%"=="0" (
    echo Done. Check output files in data\output.
)
exit /b %EXIT_CODE%

