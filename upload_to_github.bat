@echo off
echo ============================================
echo   Uploading NER project to GitHub
echo   https://github.com/96fg2kw4yk-hub/NER_-
echo ============================================
echo.

cd /d "C:\Users\liuzhen海\Desktop\python\ner"

:: Check if git is installed
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed or not in PATH.
    echo Please install Git from https://git-scm.com/download/win
    pause
    exit /b 1
)

:: Initialize git if not already done
if not exist ".git" (
    echo [1/4] Initializing git repository...
    git init
) else (
    echo [1/4] Git already initialized.
)

:: Set remote (update if changed)
echo [2/4] Setting up remote...
git remote remove origin 2>nul
git remote add origin https://github.com/96fg2kw4yk-hub/NER_-.git

:: Stage all files (except those in .gitignore)
echo [3/4] Staging files...
git add .

:: Commit
echo [4/4] Committing and pushing...
git commit -m "Upload NER project files"

:: Push to GitHub
echo.
echo Pushing to GitHub...
echo Note: You will be prompted for GitHub credentials.
echo Use your Personal Access Token as the password.
echo.
git push -u origin master 2>nul || git push -u origin main 2>nul

if %errorlevel% equ 0 (
    echo.
    echo ============================================
    echo   Upload successful!
    echo   Visit: https://github.com/96fg2kw4yk-hub/NER_-
    echo ============================================
) else (
    echo.
    echo ============================================
    echo   Push failed. Possible reasons:
    echo   1. Need to pull first:  git pull origin main --rebase
    echo   2. Need GitHub Personal Access Token for password
    echo   3. Branch name mismatch (try master or main)
    echo ============================================
)

pause
