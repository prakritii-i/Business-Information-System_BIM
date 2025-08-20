@echo off
echo =====================================================
echo Launching Essential Applications and Tools...
echo =====================================================

REM --- Define paths ---

REM Google Chrome
set "chromePath=C:\Program Files\Google\Chrome\Application\chrome.exe"

REM SQL Server 2022 Configuration Manager
set "sqlConfigPath=%ProgramData%\Microsoft\Windows\Start Menu\Programs\Microsoft SQL Server 2022\Configuration Tools\SQL Server 2022 Configuration Manager.lnk"

REM SQL Server Management Studio (SSMS)
set "ssmsPath=C:\Program Files\Microsoft SQL Server Management Studio 21\Release\Common7\IDE\SSMS.exe"

REM Visual Studio Code
set "vscodePath=C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe"

REM Services Manager
set "servicesPath=%windir%\system32\services.msc"

REM Python executable
set "pythonPath=C:\Users\LENOVO\AppData\Local\Programs\Python\Python313\python.exe"

REM Python Notebooks / Scripts
set "lab2Path=C:\Users\%USERNAME%\Desktop\BIS\src_code.py"
set "lab3Path=C:\Users\%USERNAME%\Desktop\BIS\lab3\lab3.py"

echo =====================================================
echo Opening websites in Chrome...
start "" "%chromePath%" "https://drive.google.com/drive/home"
start "" "%chromePath%" "https://mail.google.com/mail/u/0/#inbox"

echo Launching SQL Configuration Manager...
start "" "%sqlConfigPath%"

echo Launching SQL Server Management Studio...
start "" "%ssmsPath%"

echo Opening Visual Studio Code...
start "" "%vscodePath%"

echo Checking MSSQL$SQLEXPRESS service status...
sc query "MSSQL$MSSQLSERVER01" | findstr /i "RUNNING"
if %errorlevel%==0 (
    echo MSSQL$SQLEXPRESS service is already running.
) else (
    echo MSSQL$SQLEXPRESS service is not running. Attempting to start...
    net start "MSSQL$SQLEXPRESS"
    if %errorlevel%==0 (
        echo MSSQL$SQLEXPRESS service started successfully.
    ) else (
        echo Failed to start MSSQL$SQLEXPRESS service. Please check manually.
    )
)

echo =====================================================
echo Running Python Scripts...

echo Executing Lab 2: Linear Regression...
cd /d "C:\Users\LENOVO\Desktop\BIS"
"%pythonPath%" "src_code.py"
if %errorlevel%==0 (
    echo Lab 2 executed successfully.
) else (
    echo Failed to execute Lab 2.
)

echo Executing Lab 3: K-Means Clustering...
"%pythonPath%" "%lab3Path%"
if %errorlevel%==0 (
    echo Lab 3 executed successfully.
) else (
    echo Failed to execute Lab 3.
)

echo =====================================================
echo Opening Services Manager...
start "" "%servicesPath%"

echo All tasks completed.
pause
