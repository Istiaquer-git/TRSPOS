@echo off
echo TRS-POS System Setup
echo =====================

REM Check for SQL Server
echo Checking for SQL Server...
sqlcmd -? >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo SQL Server command-line tools not found.
    echo Please install SQL Server or SQL Server Express and try again.
    exit /b 1
)

REM Create database
echo Setting up database...
sqlcmd -E -i "%~dp0setup-database.sql"
if %ERRORLEVEL% NEQ 0 (
    echo Database setup failed.
    exit /b 1
)

REM Create environment file if it doesn't exist
if not exist "%~dp0..\.env" (
    echo Creating environment file...
    (
        echo POS_DB_SERVER=localhost
        echo POS_DB_NAME=POSDB
        echo POS_DB_USER=sa
        echo POS_DB_PASSWORD=password
    ) > "%~dp0..\.env"
)

REM Update App.config with connection string
echo Updating configuration...
powershell -Command "(Get-Content '%~dp0..\PosSystem\App.config') -replace '<connectionStrings>.*</connectionStrings>', '<connectionStrings><add name=\"POSDBConnection\" connectionString=\"Data Source=localhost;Initial Catalog=POSDB;User ID=sa;Password=password;\" providerName=\"System.Data.SqlClient\" /></connectionStrings>' | Set-Content '%~dp0..\PosSystem\App.config'"

echo Setup completed successfully!
echo You can now build and run the POS system.
echo Default login: username=admin, password=admin
pause