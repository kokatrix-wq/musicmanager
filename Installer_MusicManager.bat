@echo off
setlocal
set "MM_TARGET=%LOCALAPPDATA%\MusicManager"
if not exist "%~dp0app\MusicManager.exe" goto fail
robocopy "%~dp0app" "%MM_TARGET%" /E /R:2 /W:1 >nul
if errorlevel 8 goto fail
where ffmpeg.exe >nul 2>&1
if errorlevel 1 (
 winget install -e --id Gyan.FFmpeg --accept-source-agreements --accept-package-agreements
 if errorlevel 1 goto fail
)
where deno.exe >nul 2>&1
if errorlevel 1 (
 winget install -e --id DenoLand.Deno --accept-source-agreements --accept-package-agreements
 if errorlevel 1 goto fail
)
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $w=New-Object -ComObject WScript.Shell; foreach($d in @('Desktop','Programs')) {$s=$w.CreateShortcut((Join-Path ([Environment]::GetFolderPath($d)) 'Music Manager.lnk')); $s.TargetPath=Join-Path $env:MM_TARGET 'MusicManager.exe'; $s.IconLocation=$s.TargetPath; $s.WorkingDirectory=$env:MM_TARGET; $s.Save()}"
if errorlevel 1 goto fail
choice /C ON /M "Lancer Music Manager maintenant"
if errorlevel 2 exit /b 0
powershell -NoProfile -Command "$env:Path=[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User'); Start-Process -FilePath (Join-Path $env:MM_TARGET 'MusicManager.exe')"
exit /b
:fail
echo Installation interrompue. Verifiez les messages puis relancez ce fichier.
pause
exit /b 1
