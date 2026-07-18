#!/usr/bin/env python3
"""
Upload local github folder to GitHub repository
Supports Git LFS for large files (>100MB)

Usage:
    python upload_to_github.py

Requirements: git must be installed
"""
import os
import subprocess
import sys


def run_cmd(cmd, cwd=None, capture_output=True):
    print(f'Running: {cmd}')
    result = subprocess.run(cmd, shell=True, cwd=cwd, 
                           capture_output=capture_output, text=True)
    if result.stdout:
        print(result.stdout)
    if result.stderr:
        print(result.stderr)
    return result.returncode, result.stdout, result.stderr


def main():
    GITHUB_REPO = "https://github.com/QIN921/user_study_eccv.git"
    LOCAL_DIR = os.path.dirname(os.path.abspath(__file__))
    
    print("=" * 60)
    print("  Upload github folder to GitHub Repository")
    print("=" * 60)
    print(f"Repository: {GITHUB_REPO}")
    print(f"Local path: {LOCAL_DIR}")
    print()

    print("[1/6] Checking if git is installed...")
    code, stdout, stderr = run_cmd("git --version", capture_output=True)
    if code != 0:
        print("ERROR: Git is not installed!")
        print("Please download and install Git from: https://git-scm.com/download/win")
        sys.exit(1)
    print("Git is installed.")
    print()

    print("[2/6] Checking git-lfs...")
    code, stdout, stderr = run_cmd("git lfs --version", capture_output=True)
    if code != 0:
        print("Git LFS not installed, installing...")
        code, stdout, stderr = run_cmd("git lfs install", capture_output=True)
        if code != 0:
            print("WARNING: Git LFS installation failed")
            print("Large files (>100MB) may fail to upload")
            print("Consider installing Git LFS manually: https://git-lfs.com/")
        else:
            print("Git LFS installed successfully")
    else:
        print("Git LFS is installed.")
    print()

    os.chdir(LOCAL_DIR)

    print("[3/6] Initializing git repository...")
    if not os.path.exists(".git"):
        run_cmd("git init")
        run_cmd('git config user.name "QIN921"')
        run_cmd('git config user.email "your.email@example.com"')
        run_cmd("git branch -M main")
        print("Git repo initialized.")
    else:
        print("Git repo already initialized.")
    print()

    print("[4/6] Adding remote repository...")
    run_cmd("git remote remove origin", capture_output=True)
    run_cmd(f'git remote add origin "{GITHUB_REPO}"')
    print(f"Remote added: {GITHUB_REPO}")
    print()

    print("[5/6] Configuring git for large files...")
    run_cmd("git config core.autocrlf false")
    run_cmd("git config core.safecrlf false")
    run_cmd("git config http.postBuffer 524288000")
    run_cmd("git config https.postBuffer 524288000")
    
    print("Setting up Git LFS for image files...")
    run_cmd("git lfs track \"*.png\"")
    run_cmd("git lfs track \"*.jpg\"")
    run_cmd("git lfs track \"*.jpeg\"")
    run_cmd("git lfs track \"*.gif\"")
    print()

    print("[6/6] Adding files and committing...")
    print("This may take a while for large files...")
    run_cmd("git add .")
    
    print("Committing...")
    run_cmd('git commit -m "Initial commit: user study images for ECCV26"')
    print()

    print("=" * 60)
    print("  Pushing to GitHub...")
    print("=" * 60)
    print("Note: If this is your first push, you may need to enter your GitHub credentials.")
    print("For token authentication, use your GitHub Personal Access Token as password.")
    print()
    
    code, stdout, stderr = run_cmd("git push -u origin main", capture_output=False)
    
    print()
    if code == 0:
        print("=" * 60)
        print("  SUCCESS! Files uploaded to GitHub.")
        print("=" * 60)
        print(f"URL: https://github.com/QIN921/user_study_eccv")
    else:
        print("=" * 60)
        print("  FAILED! Please check the error above.")
        print("=" * 60)
        print("Common issues:")
        print("1. GitHub credentials incorrect")
        print("2. Repository doesn't exist or not accessible")
        print("3. Network issues")
        print("4. Files too large - ensure Git LFS is properly installed")
        print()
        print("Alternative: Try SSH authentication or increase timeout:")
        print("  git config --global http.lowSpeedLimit 0")
        print("  git config --global http.lowSpeedTime 999999")


if __name__ == "__main__":
    main()
