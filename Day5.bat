
@echo off
title Password Generator Menu
color 0A

:menu
cls
echo ==============================
echo      PASSWORD GENERATOR
echo ==============================
echo.
echo 1. Generate 10 Passwords
echo 2. Generate 50 Passwords
echo 3. Generate 100 Passwords
echo 4. Open Password File
echo 5. Exit
echo.
echo ==============================

set /p choice=Enter your choice (1/2/3/4/5):

if "%choice%"=="1" set count=10& goto generate
if "%choice%"=="2" set count=50& goto generate
if "%choice%"=="3" set count=100& goto generate

if "%choice%"=="4" (
    if exist passwords.txt start notepad passwords.txt
    if not exist passwords.txt echo No password file found!
    pause
    goto menu
)

if "%choice%"=="5" (
    echo Bye!
    exit
)

echo Wrong choice! Try again.
pause
goto menu

:generate
powershell -NoProfile -Command "$c='abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%%^&*'; $r=[System.Security.Cryptography.RandomNumberGenerator]::Create(); $f=New-Object System.IO.StreamWriter('passwords.txt'); 1..%count% | ForEach-Object { $b=New-Object byte[] 16; $r.GetBytes($b); $p=-join ($b | ForEach-Object { $c[$_ %% $c.Length] }); $f.WriteLine($p) }; $f.Close(); $r.Dispose()"

echo.
echo %count% Passwords Generated Successfully!
echo Saved in passwords.txt
pause
goto menu
