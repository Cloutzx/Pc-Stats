@echo off
title Windows Mega Toolbox - Created by Cloutz
mode con: cols=95 lines=35
color 0a

:: INTRO WITH ASCII LOGO
cls
echo   ____ _             _       
echo  / ___^| ^| ___  _   _^| ^|_ ____ 
echo ^| ^|   ^| ^|/ _ \^| ^| ^| ^| __^|_  /
echo ^| ^|___^| ^| (_) ^| ^|_^| ^| ^|_ / / 
echo  \____^|_^|\___/ \__,_^|\__/___^|
echo.
echo                Created by: Cloutz
echo.
pause

:menu
cls
echo ==============================================================
echo                WINDOWS MEGA TOOLBOX - CLOUTZ
echo ==============================================================
echo.
echo  1 - System Information
echo  2 - Repair Tools
echo  3 - Monitoring Tools
echo  4 - Benchmarks
echo  5 - Network Tools
echo  6 - Performance Tweaks
echo  7 - Drive / File Tools
echo  8 - Exit
echo.
choice /c 12345678 /n /m "Choose: "
set sel=%errorlevel%

if %sel%==1 goto systeminfo
if %sel%==2 goto repair
if %sel%==3 goto monitor
if %sel%==4 goto benchmark
if %sel%==5 goto network
if %sel%==6 goto tweaks
if %sel%==7 goto drivemenu
if %sel%==8 exit
goto menu


:: =======================================================
:: SYSTEM INFORMATION (PowerShell, WMIC-free)
:: =======================================================
:systeminfo
cls
echo =================== SYSTEM INFORMATION =====================
echo.

echo CPU:
powershell -command "Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name"
echo.

echo GPU:
powershell -command "Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty Name"
echo.

echo Total RAM:
powershell -command "(Get-CimInstance Win32_PhysicalMemory | Measure-Object -Property Capacity -Sum).Sum /1GB"
echo GB
echo.

echo OS:
powershell -command "Get-CimInstance Win32_OperatingSystem | Select Caption, OSArchitecture, Version"
echo.

echo Drives:
powershell -command "Get-PhysicalDisk | Select FriendlyName, MediaType, Size, SerialNumber"
echo.

pause
goto menu


:: =======================================================
:: REPAIR TOOLS
:: =======================================================
:repair
cls
echo ======================= REPAIR TOOLS ========================
echo.
echo 1 - Reset Internet (DNS/IP/Winsock)
echo 2 - Run SFC Scan
echo 3 - Run DISM RestoreHealth
echo 4 - Restart Explorer
echo 5 - Clear Temp Files
echo 6 - Back
echo.

choice /c 123456 /n /m "Choose: "
set r=%errorlevel%

if %r%==1 (
    ipconfig /flushdns
    ipconfig /release
    ipconfig /renew
    netsh winsock reset
    echo Done!
    pause
    goto repair
)

if %r%==2 sfc /scannow & pause & goto repair
if %r%==3 DISM /Online /Cleanup-Image /RestoreHealth & pause & goto repair
if %r%==4 taskkill /f /im explorer.exe & start explorer.exe & pause & goto repair

if %r%==5 (
    echo Cleaning temp files...
    del /s /f /q "%temp%\*"
    del /s /f /q "C:\Windows\Temp\*"
    echo Done!
    pause
    goto repair
)

if %r%==6 goto menu
goto repair


:: =======================================================
:: MONITORING TOOLS
:: =======================================================
:monitor
cls
echo ===================== MONITORING TOOLS ======================
echo.
echo 1 - Live CPU/RAM Monitor
echo 2 - Top Processes
echo 3 - Back
echo.

choice /c 123 /n /m "Choose: "
set m=%errorlevel%

if %m%==1 (
    powershell -command "while($true){cls; Get-Counter '\Processor(_Total)\% Processor Time'; Get-Counter '\Memory\Available MBytes'; Start-Sleep 1}"
)

if %m%==2 tasklist | more & pause & goto monitor
if %m%==3 goto menu
goto monitor


:: =======================================================
:: BENCHMARKS
:: =======================================================
:benchmark
cls
echo ======================= BENCHMARKS ==========================
echo.
echo 1 - CPU Benchmark (Math Loop)
echo 2 - RAM Test (500MB Allocation)
echo 3 - Disk Speed Test (WinSAT)
echo 4 - Back
echo.

choice /c 1234 /n /m "Choose: "
set b=%errorlevel%

if %b%==1 (
    powershell -command "$t = Measure-Command { for ($i=0;$i -lt 5000000;$i++){2+2}}; $t"
    pause
    goto benchmark
)

if %b%==2 (
    powershell -command "$a = New-Object byte[] (500MB); 'RAM Allocated Successfully.'"
    pause
    goto benchmark
)

if %b%==3 (
    powershell -command "winsat disk"
    pause
    goto benchmark
)

if %b%==4 goto menu
goto benchmark


:: =======================================================
:: NETWORK TOOLS
:: =======================================================
:network
cls
echo ======================= NETWORK TOOLS ======================
echo.
echo 1 - Show Local IP
echo 2 - Show Public IP
echo 3 - Show Network Adapters
echo 4 - Show Saved Wi-Fi Passwords
echo 5 - Back
echo.

choice /c 12345 /n /m "Choose: "
set n=%errorlevel%

if %n%==1 ipconfig | findstr IPv4 & pause & goto network

if %n%==2 (
    powershell -command "(Invoke-WebRequest -UseBasicParsing https://api.ipify.org).Content"
    echo.
    pause
    goto network
)

if %n%==3 ipconfig /all & pause & goto network

if %n%==4 goto wifi

if %n%==5 goto menu
goto network

:: =======================================================
:: WI-FI PASSWORD VIEWER
:: =======================================================
:wifi
cls
echo ===================== WI-FI PASSWORD VIEWER =====================
echo.
echo Saved Wi-Fi Networks:
echo ------------------------------------------------------------
netsh wlan show profiles
echo.
set /p ss=Enter Wi-Fi profile name EXACTLY as shown: 
echo.
echo Password for "%ss%":
netsh wlan show profile name="%ss%" key=clear | findstr /i "Key Content"
echo.
pause
goto network

:: =======================================================
:: PERFORMANCE TWEAKS
:: =======================================================
:tweaks
cls
echo ===================== PERFORMANCE TWEAKS ====================
echo.
echo 1 - Enable Ultimate Performance Mode
echo 2 - Disable Hibernation
echo 3 - Show Startup Programs
echo 4 - Back
echo.

choice /c 1234 /n /m "Choose: "
set t=%errorlevel%

if %t%==1 powercfg -setactive scheme_min & echo Enabled! & pause & goto tweaks
if %t%==2 powercfg -h off & echo Hibernation Off & pause & goto tweaks
if %t%==3 powershell -command "Get-CimInstance Win32_StartupCommand" & pause & goto tweaks
if %t%==4 goto menu
goto tweaks


:: =======================================================
:: DRIVE / FILE TOOLS
:: =======================================================
:drivemenu
cls
echo ===================== DRIVE / FILE TOOLS ====================
echo.
echo 1 - Drive Health
echo 2 - List Drives
echo 3 - Quick Backup (Documents ^> USB)
echo 4 - Back
echo.

choice /c 1234 /n /m "Choose: "
set d=%errorlevel%

if %d%==1 powershell -command "Get-PhysicalDisk | Select FriendlyName, HealthStatus" & pause & goto drivemenu
if %d%==2 powershell -command "Get-Volume | Select DriveLetter, FileSystemLabel, SizeRemaining, Size" & pause & goto drivemenu

if %d%==3 (
    set SOURCE=%USERPROFILE%\Documents
    set DEST=E:\Backup
    xcopy "%SOURCE%" "%DEST%" /E /H /C /I /Y
    echo Backup Complete!
    pause
    goto drivemenu
)

if %d%==4 goto menu
goto drivemenu