@echo off
set "P=%~dp0index.html"
set "F=--kiosk --autoplay-policy=no-user-gesture-required --disable-features=Translate --no-first-run"
for %%B in ("%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do if exist %%B start "" %%B %F% --user-data-dir="%TEMP%\gta6_profile" "file:///%P:\=/%" & exit /b
for %%B in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe") do if exist %%B start "" %%B %F% --user-data-dir="%TEMP%\gta6_profile" "file:///%P:\=/%" & exit /b
start "" "%P%"
