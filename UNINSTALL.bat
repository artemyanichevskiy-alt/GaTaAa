@echo off
chcp 65001 >nul
echo Удалить GTA VI? Нажми любую клавишу, чтобы продолжить, или закрой окно.
pause >nul
del "%USERPROFILE%\Desktop\GTA VI.lnk" 2>nul
for /f "delims=" %%D in ('powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"') do del "%%D\GTA VI.lnk" 2>nul
set "T=%~dp0"
start "" /min cmd /c "timeout /t 2 >nul & rmdir /s /q "%T%""
exit
