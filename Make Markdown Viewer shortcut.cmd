@echo off
rem Creates "Markdown Viewer.lnk" in this folder: a shortcut that opens Markdown Viewer and has its icon.
rem Keep this file, md-viewer.ico and Open in MD Viewer.cmd in the same folder.
rem Nothing is installed. If you move the folder, run this again.
setlocal DisableDelayedExpansion
set "APP_HOME=%~dp0"
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; try { $d=$env:APP_HOME.TrimEnd('\'); $i=Join-Path $d 'md-viewer.ico'; $p=Join-Path $d 'Open in MD Viewer.cmd'; foreach($f in 'md-viewer.ico','md-viewer.html','Open in MD Viewer.cmd'){ if(-not (Test-Path -LiteralPath (Join-Path $d $f))){ throw ($f+' was not found next to this file.') } }; $n=Join-Path $d 'Markdown Viewer.lnk'; $t=Join-Path (New-Object -ComObject Scripting.FileSystemObject).GetFolder($env:TEMP).ShortPath ('app-'+$PID+'.lnk'); $b=(New-Object -ComObject WScript.Shell).CreateShortcut($t); $b.TargetPath=$env:ComSpec; $b.Description='Markdown Viewer'; $b.Save(); Move-Item -LiteralPath $t -Destination $n -Force; $l=(New-Object -ComObject Shell.Application).NameSpace($d).ParseName('Markdown Viewer.lnk').GetLink; $l.Path=$p; $l.WorkingDirectory=$d; $l.ShowCommand=7; $l.SetIconLocation($i,0); $l.Save(); Write-Host 'Done. Created Markdown Viewer.lnk. You can move it to your Desktop.' } catch { Write-Host $_.Exception.Message; exit 1 }"
set "APP_RESULT=%errorlevel%"
if not defined APP_QUIET pause
exit /b %APP_RESULT%
