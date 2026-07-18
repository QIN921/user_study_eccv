@echo off
chcp 65001 >nul
echo ============================================
echo   Upload github folder to GitHub Repository
echo ============================================
echo.
echo Repository: https://github.com/QIN921/user_study_eccv
echo Local path: %~dp0
echo.

set "GITHUB_REPO=https://github.com/QIN921/user_study_eccv.git"
set "LOCAL_DIR=%~dp0"

cd /d "%LOCAL_DIR%"

echo [1/5] Checking if git is installed...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed!
    echo Please download and install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)
echo Git is installed.

echo.
echo [2/5] Initializing git repository...
if not exist ".git" (
    echo Initializing new git repo...
    git init
    git config user.name "QIN921"
    git config user.email "your.email@example.com"
    git branch -M main
) else (
    echo Git repo already initialized.
)

echo.
echo [3/5] Adding remote repository...
git remote remove origin >nul 2>&1
git remote add origin "%GITHUB_REPO%"
echo Remote added: %GITHUB_REPO%

echo.
echo [4/5] Configuring git for large files...
echo Setting git config for large files...
git config core.autocrlf false
git config core.safecrlf false
git config http.postBuffer 524288000
git config https.postBuffer 524288000

echo.
echo [5/5] Adding files and committing...
echo This may take a while for large files...
git add .
git commit -m "Initial commit: user study images for ECCV26"

echo.
echo ============================================
echo   Pushing to GitHub...
echo ============================================
echo Note: If this is your first push, you may need to enter your GitHub credentials.
echo For token authentication, use your GitHub Personal Access Token as password.
echo.
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ============================================
    echo   SUCCESS! Files uploaded to GitHub.
    echo ============================================
    echo URL: https://github.com/QIN921/user_study_eccv
) else (
    echo.
    echo ============================================
    echo   FAILED! Please check the error above.
    echo ============================================
    echo Common issues:
    echo 1. GitHub credentials incorrect
    echo 2. Repository doesn't exist or not accessible
    echo 3. Network issues
    echo 4. Files too large - consider using git-lfs
)

pause
