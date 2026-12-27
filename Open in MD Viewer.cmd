@echo off
rem Opens a Markdown file in md-viewer.html. Keep both files in the same folder.
rem It never changes your note: it puts a copy of it inside a temporary page and opens that.
setlocal DisableDelayedExpansion
set "MDV_HOME=%~dp0"
if not exist "%MDV_HOME%md-viewer.html" (
  echo md-viewer.html was not found next to this file.
  pause
  exit /b 1
)
if "%~1"=="" (
  start "" "%MDV_HOME%md-viewer.html"
  exit /b
)
set "MDV_NOTE=%~f1"
powershell -NoProfile -WindowStyle Hidden -Command "$ErrorActionPreference='Stop'; $u=New-Object Text.UTF8Encoding $false; $n=$env:MDV_NOTE; $d=Join-Path $env:TEMP 'md-viewer'; [void][IO.Directory]::CreateDirectory($d); Get-ChildItem -LiteralPath $d -Filter *.html | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-1) } | Remove-Item -ErrorAction SilentlyContinue; $data=[Convert]::ToBase64String($u.GetBytes([IO.Path]::GetFileName($n)))+':'+[Convert]::ToBase64String([IO.File]::ReadAllBytes($n)); $h=[IO.File]::ReadAllText($env:MDV_HOME+'md-viewer.html',$u).Replace('MDV_NOTE_HERE',$data); $id=[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($u.GetBytes($n))).Replace('-','').Substring(0,16); $o=Join-Path $d ($id+'.html'); [IO.File]::WriteAllText($o,$h,$u); Start-Process -FilePath $o"
if errorlevel 1 pause
