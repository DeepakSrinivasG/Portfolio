@echo off
setlocal
title Publish Deepak's portfolio
set "SRC=%~dp0"
set "WORK=%TEMP%\deepak_portfolio_%RANDOM%%RANDOM%"
where git >nul 2>nul
if errorlevel 1 goto nogit
echo Getting the live version from GitHub...
git clone -q https://github.com/DeepakSrinivasG/Portfolio.git "%WORK%"
if errorlevel 1 goto fail
for %%F in (index.html 404.html favicon.svg resume.html resume.pdf) do copy /Y "%SRC%%%F" "%WORK%\" >nul || goto fail
for %%D in (css js fonts images) do xcopy "%SRC%%%D" "%WORK%\%%D\" /E /Y /I /Q >nul || goto fail
copy /Y "%SRC%resume.pdf" "%WORK%\Deepak_Srinivas_Resume_SDET.pdf" >nul || goto fail
cd /d "%WORK%"
git add -A
git diff --cached --quiet
if not errorlevel 1 goto same
echo.
echo These files will change on the live site:
git status --short
echo.
git config user.name >nul
if errorlevel 1 goto noname
git config user.email >nul
if errorlevel 1 goto noname
:ask
choice /C YN /M "Publish to https://deepaksrinivasg.github.io/Portfolio/ now"
if errorlevel 2 goto stop
git commit -q -m "Redesign portfolio with interactive career drive, tests and working resume PDF"
if errorlevel 1 goto fail
git push origin main
if errorlevel 1 goto fail
echo.
echo Published. The live site updates in a minute or two.
goto end
:noname
echo Git needs a name and email to label this update. They are public in the repo history.
set /p "GNAME=Name: "
set /p "GMAIL=Email: "
git config user.name "%GNAME%"
git config user.email "%GMAIL%"
goto ask
:same
echo The live repo already matches this folder. Nothing to publish.
goto end
:stop
echo Stopped. Nothing was published.
goto end
:nogit
echo Git isn't installed on this PC. Get it from https://git-scm.com/download/win and run this again.
goto end
:fail
echo.
echo That didn't work, so nothing was published. Copy the message above and send it to Claude.
:end
echo.
pause
