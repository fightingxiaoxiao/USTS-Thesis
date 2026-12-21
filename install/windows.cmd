@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem Fresh installs only. Use the same TUNA mirror for the installer and packages.
where.exe xelatex.exe >nul 2>&1 && goto existing
for /d %%D in ("%SystemDrive%\texlive\20??") do if exist "%%D\bin\windows\xelatex.exe" goto existing
set "repo=https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/tlnet"
set "tmpdir=%TEMP%\usts-tex-%RANDOM%-%RANDOM%"
mkdir "%tmpdir%" || exit /b 1
pushd "%tmpdir%" || exit /b 1
echo Downloading the TeX Live installer from TUNA...
curl.exe -fSL --proto "=https" --retry 3 -o install-tl.zip "%repo%/install-tl.zip" || goto failed
curl.exe -fsSL --proto "=https" --retry 3 -o install-tl.zip.sha512 "%repo%/install-tl.zip.sha512" || goto failed
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $expected=((Get-Content -Raw install-tl.zip.sha512) -split '\s+')[0]; if ((Get-FileHash install-tl.zip -Algorithm SHA512).Hash -ne $expected) {throw 'SHA-512 mismatch'}" || goto failed
tar.exe -xf install-tl.zip || goto failed
set "setup="
for /d %%D in (install-tl-*) do if exist "%%D\install-tl-windows.bat" set "setup=%%D\install-tl-windows.bat"
if not defined setup goto failed
echo Installing full TeX Live. Keep this window open.
call "%setup%" -no-gui -no-interaction -scheme full -repository "%repo%"
if errorlevel 1 goto failed
popd
rmdir /s /q "%tmpdir%"
echo Open a new terminal and run xelatex --version, latexmk -v and biber --version.
exit /b 0

:existing
echo XeLaTeX found. Skipping installation. Check the three versions in chapter 1.
exit /b 0

:failed
popd
echo Installation failed. Check the output above or use the manual installation in chapter 1.
echo Temporary files: "%tmpdir%"
exit /b 1
