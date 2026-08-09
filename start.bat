@echo off
:start

:: Server config
set serverConfig=serverDZ.cfg

:: Logical CPU cores
set serverCPU=2

:: Profile folder
set profiles=profiles

title %serverName% batch

cd "%serverLocation%"

echo (%time%) %serverName% started.

:: Launch parameters
start "DayZ Server" /min "DayZServer_x64.exe" ^
  -config=%serverConfig% ^
  -port=%serverPort% ^
  -profiles=%profiles% ^
  -cpuCount=%serverCPU% ^
  -BEPath=battleye ^
  -dologs -adminlog -netlog -freezecheck ^
  -mod=@CF   Delete this line if you have no mods, i just left it here for reference. If you delete it also delete the " ^ " from line above after freezecheck
:: 4 hours (14400s) minus a bit for graceful shutdown
timeout 14390

taskkill /im DayZServer_x64.exe /F
timeout 10

goto start
