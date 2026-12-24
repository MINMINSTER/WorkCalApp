@echo off
setlocal
rem Set the application folder name here if it changes.
set "APP_FOLDER=src"
rem Set this to the final folder name shown in chrome://version under Profile Path.
set "CHROME_PROFILE=Default"
set "APP_HTML=%~dp0..\%APP_FOLDER%\test.html"
set "CHROME_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME_EXE%" set "CHROME_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME_EXE%" (
  echo Chrome was not found. Install Google Chrome first.
  pause
  exit /b 1
)
if not exist "%APP_HTML%" (
  echo Application was not found: "%APP_HTML%"
  echo Check APP_FOLDER and the repository folder layout.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$app = (Resolve-Path -LiteralPath $env:APP_HTML).Path; $uri = ([System.Uri]$app).AbsoluteUri; $desktop = [Environment]::GetFolderPath('Desktop'); $shortcutName = -join ([char[]](0x306F,0x305F,0x3089,0x304D,0x30DA,0x30F3,0x30AE,0x30F3)); $link = Join-Path $desktop ($shortcutName + '.lnk'); $shell = New-Object -ComObject WScript.Shell; $sc = $shell.CreateShortcut($link); $sc.TargetPath = $env:CHROME_EXE; $sc.Arguments = '--app=' + $uri + ' --profile-directory="' + $env:CHROME_PROFILE + '"'; $sc.WorkingDirectory = Split-Path -Parent $app; $sc.Description = 'Hataraki Penguin'; $sc.Save()"
if errorlevel 1 (
  echo Failed to create shortcut.
  pause
  exit /b 1
)
echo Created the Hataraki Penguin shortcut on the desktop.
echo Chrome profile: %CHROME_PROFILE%
endlocal
pause



