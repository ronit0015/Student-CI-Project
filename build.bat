@echo off
REM Build script that Jenkins runs for Student-CI-Project.
REM Jenkins can call this file, or you can paste these lines straight
REM into "Execute Windows batch command".

echo === CI Build Started ===
echo Build number: %BUILD_NUMBER%
echo Workspace: %WORKSPACE%

echo.
echo Checking source files...
dir /s /b *.py

echo.
echo Python version on this agent:
python --version
if errorlevel 1 (
    echo Python was not found on the Jenkins agent
    exit /b 1
)

echo.
echo === Running the application ===
python -m app.calculator
if errorlevel 1 (
    echo APPLICATION FAILED TO RUN
    exit /b 1
)

echo.
echo === Running Application Tests ===
python -m unittest discover -s tests -t . -v
if errorlevel 1 (
    echo TESTS FAILED
    exit /b 1
)

echo.
echo === CI Build Completed Successfully ===
exit /b 0
