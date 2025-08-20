@echo off
setlocal enabledelayedexpansion

:: === Step 1: Launch Essential Applications ===
echo Launching Google Chrome...
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe"

echo Launching Visual Studio Code...
start "" "C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe"

echo Launching SQL Server Management Studio (SSMS)...
start "" "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Microsoft SQL Server 2022\Configuration Tools\SQL Server 2022 Configuration Manager.lnk"

:: === Step 2: MSSQL$SQLEXPRESS Service Check ===
echo Checking SQL Server SQLEXPRESS service...
sc query DESKTOP-2O6KA53\MSSQLSERVER01 | findstr /I "RUNNING" >nul
if %errorlevel%==0 (
    echo DESKTOP-2O6KA53\MSSQLSERVER01 is already running.
) else (
    echo DESKTOP-2O6KA53\MSSQLSERVER01 is not running. Attempting to start...
    net start DESKTOP-2O6KA53\MSSQLSERVER01
    if %errorlevel%==0 (
        echo DESKTOP-2O6KA53\MSSQLSERVER01 started successfully.
    ) else (
        echo Failed to start MSSQL$SQLEXPRESS. Please check manually.
    )
)

:: === Step 3: Open Lab Python Files ===
set "LAB2=C:\Users\%USERNAME%\Desktop\BIS\Lab_2.ipynb"
set "LAB3=C:\Users\%USERNAME%\Desktop\BIS\lab3\lab3.py"

echo Opening Lab 2: Linear Regression...
if exist "!LAB2!" (
    start "" "C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe" "!LAB2!"
) else (
    echo Lab 2 file not found: !LAB2!
)

echo Opening Lab 3: K-Means Clustering...
if exist "!LAB3!" (
    start "" "C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe" "!LAB3!"
) else (
    echo Lab 3 file not found: !LAB3!
)

echo All tasks executed. Exiting.
timeout /t 3

