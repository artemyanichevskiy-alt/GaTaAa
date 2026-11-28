@echo off
chcp 65001 >nul
title Установка GTA VI
cd /d "%~dp0"

if not exist "index.html" (
  echo [ОШИБКА] Не найден index.html.
  echo Сначала РАСПАКУЙ архив: правая кнопка на ZIP - Извлечь все.
  echo Запускать файл прямо из архива нельзя.
  pause
  exit /b 1
)
echo %~dp0 | find /i "\Temp\" >nul && (
  echo [ОШИБКА] Ты запустил файл из архива, не распаковав его.
  echo Правая кнопка на ZIP - Извлечь все, потом запусти INSTALL.bat из новой папки.
  pause
  exit /b 1
)

echo ==============================
echo        УСТАНОВКА GTA VI
echo ==============================
echo.
echo Куда установить?
echo   Enter - на диск C (по умолчанию)
echo   Или введи букву диска, например D
echo.
set "L="
set /p "L=Диск: "
if defined L (
  set "DEST=%L:~0,1%:\Games\GTA VI"
) else (
  set "DEST=%LocalAppData%\GTA VI"
)
if not exist "%DEST:~0,3%" (
  echo [ОШИБКА] Диск "%DEST:~0,3%" не найден.
  pause
  exit /b 1
)

echo.
echo Копирую файлы в "%DEST%" ...
robocopy "%~dp0." "%DEST%" index.html human.js island.js model.js *.mp4 *.jpg *.png GTA_VI.ico GTA_VI_Launcher.bat UNINSTALL.bat /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (
  echo [ОШИБКА] Не удалось скопировать файлы. Выбери другой диск.
  pause
  exit /b 1
)

set "GTA_DEST=%DEST%"
powershell -NoProfile -Command "$d=$env:GTA_DEST;$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\GTA VI.lnk');$s.TargetPath=$d+'\GTA_VI_Launcher.bat';$s.WorkingDirectory=$d;$s.IconLocation=$d+'\GTA_VI.ico';$s.WindowStyle=7;$s.Save()"

echo.
echo Готово! На рабочем столе появилась иконка GTA VI.
echo Запускаю игру...
start "" "%DEST%\GTA_VI_Launcher.bat"
timeout /t 3 >nul
