@echo off
setlocal
echo Fermez Music Manager avant de continuer.
choice /C ON /M "Conserver les musiques et les profils"
if errorlevel 3 exit /b 1
if errorlevel 2 (set "MM_ERASE=yes") else (set "MM_ERASE=no")
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $base=[Environment]::GetFolderPath('LocalApplicationData'); $p=Join-Path $base 'MusicManager'; if(!(Test-Path -LiteralPath $p)){exit}; $resolved=(Resolve-Path -LiteralPath $p).Path; if($resolved -ne $p -or ((Get-Item -LiteralPath $p).Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Dossier inattendu'}; foreach($d in @('Desktop','Programs')){$s=Join-Path ([Environment]::GetFolderPath($d)) 'Music Manager.lnk'; if(Test-Path -LiteralPath $s){Remove-Item -LiteralPath $s}}; if($env:MM_ERASE -eq 'yes'){Remove-Item -LiteralPath $resolved -Recurse -Force}else{foreach($n in @('MusicManager.exe','_internal')){$f=Join-Path $resolved $n; if(Test-Path -LiteralPath $f){if((Resolve-Path -LiteralPath $f).Path -ne $f){throw 'Chemin inattendu'}; Remove-Item -LiteralPath $f -Recurse -Force}}}"
pause
