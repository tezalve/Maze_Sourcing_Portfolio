@echo off
rem Deploy: stage everything, commit with your message, push to GitHub (Vercel redeploys automatically).
rem Usage: double-click and type the message, or run: deploy.bat Your commit message
cd /d "%~dp0"

set "MSG=%*"
if not defined MSG set /p "MSG=Commit message: "
if not defined MSG (
  echo No commit message entered. Nothing was done.
  pause
  exit /b 1
)

git add .
git commit -m "%MSG%"
if errorlevel 1 (
  echo.
  echo Commit did not go through ^(nothing to commit, or an error above^). Not pushing.
  pause
  exit /b 1
)

git push
if errorlevel 1 (
  echo.
  echo Push failed. See the message above.
  pause
  exit /b 1
)

echo.
echo Done. Vercel will redeploy in a minute or so.
pause
