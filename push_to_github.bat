@echo off
echo ========================================
echo Push to GitHub
echo ========================================
echo.
set /p username="Enter your GitHub username: "
echo.
echo Adding remote origin...
git remote add origin https://github.com/%username%/download-organizer.git
echo.
echo Setting main branch...
git branch -M main
echo.
echo Pushing to GitHub...
git push -u origin main
echo.
echo ========================================
echo Done! Your code is now on GitHub!
echo ========================================
echo.
echo Repository URL: https://github.com/%username%/download-organizer
echo.
pause