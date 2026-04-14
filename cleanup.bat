@echo off
color 0A
echo Cleaning system...

:: Delete temp files
del /s /f /q C:\Windows\Temp\*.*
del /s /f /q %temp%\*.*

:: Delete prefetch
del /s /f /q C:\Windows\Prefetch\*.*

:: Clear Windows Update cache
net stop wuauserv
del /s /f /q C:\Windows\SoftwareDistribution\Download\*.*
net start wuauserv

:: Clear logs
del /s /f /q C:\Windows\Logs\*.*

:: Empty recycle bin
rd /s /q C:\$Recycle.Bin

echo Done!
pause