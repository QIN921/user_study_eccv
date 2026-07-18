#!/bin/bash
set -e

GITHUB_REPO="https://github.com/QIN921/user_study_eccv.git"
LOCAL_DIR=$(cd "$(dirname "$0")" && pwd)

echo "============================================"
echo "  Upload github folder to GitHub Repository"
echo "============================================"
echo "Repository: $GITHUB_REPO"
echo "Local path: $LOCAL_DIR"
echo ""

cd "$LOCAL_DIR"

echo "[1/6] Checking git installation..."
if ! command -v git &> /dev/null; then
    echo "ERROR: Git is not installed!"
    exit 1
fi
echo "Git is installed: $(git --version)"
echo ""

echo "[2/6] Checking git-lfs..."
if ! command -v git-lfs &> /dev/null; then
    echo "Git LFS not found, installing..."
    git lfs install || {
        echo "WARNING: Git LFS installation failed"
        echo "Large files (>100MB) may fail to upload"
    }
else
    echo "Git LFS is installed: $(git-lfs --version)"
fi
echo ""

echo "[3/6] Initializing git repository..."
if [ ! -d ".git" ]; then
    echo "Initializing new git repo..."
    git init
    git config user.name "QIN921"
    git config user.email "your.email@example.com"
    git branch -M main
else
    echo "Git repo already initialized."
fi
echo ""

echo "[4/6] Configuring remote repository..."
git remote remove origin 2>/dev/null || true
git remote add origin "$GITHUB_REPO"
echo "Remote added: $GITHUB_REPO"
echo ""

echo "[5/6] Configuring git for large files and proxy..."
git config core.autocrlf false
git config core.safecrlf false
git config http.postBuffer 524288000
git config https.postBuffer 524288000

echo "Configuring proxy (SOCKS5, port 7897)..."
git config http.proxy socks5://127.0.0.1:7897
git config https.proxy socks5://127.0.0.1:7897

echo "Setting up Git LFS for image files..."
git lfs track "*.png"
git lfs track "*.jpg"
git lfs track "*.jpeg"
git lfs track "*.gif"
echo ""

echo "[6/6] Adding files and committing..."
echo "This may take a while for large files..."
git add .

echo "Committing..."
git commit -m "Initial commit: user study images for ECCV26"
echo ""

echo "============================================"
echo "  Pushing to GitHub..."
echo "============================================"
echo "Note: If this is your first push, you may need to enter your GitHub credentials."
echo "For token authentication, use your GitHub Personal Access Token as password."
echo ""

git push -u origin main

echo ""
echo "============================================"
echo "  SUCCESS! Files uploaded to GitHub."
echo "============================================"
echo "URL: https://github.com/QIN921/user_study_eccv"
