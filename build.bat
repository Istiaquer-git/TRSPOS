@echo off
echo TRS-POS System Build Tool
echo ========================

if "%1"=="" goto help
if "%1"=="setup" goto setup
if "%1"=="build" goto build
if "%1"=="run" goto run
if "%1"=="clean" goto clean
if "%1"=="help" goto help

:setup
echo Setting up TRS-POS system...
call Setup\setup.bat
goto end

:build
echo Building TRS-POS system...
msbuild PosSystem.sln /p:Configuration=Release
goto end

:run
echo Running TRS-POS system...
start "" "PosSystem\bin\Release\PosSystem.exe"
goto end

:clean
echo Cleaning build artifacts...
msbuild PosSystem.sln /t:Clean
goto end

:help
echo Usage: build.bat [command]
echo.
echo Available commands:
echo   setup  - Set up database and configuration
echo   build  - Build the application
echo   run    - Run the application
echo   clean  - Clean build artifacts
echo   help   - Show this help message
goto end

:end