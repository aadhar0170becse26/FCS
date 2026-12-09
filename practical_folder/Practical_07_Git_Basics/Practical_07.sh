#!/bin/bash
# Step 1: Install and configure Git
sudo apt update
sudo apt install git -y
git --version
git config --global user.name "aadhar0170becse26"
git config --global user.email "aadhar0170.becse26@chitkara.edu.in"
git config --global init.defaultBranch main
git config --list

# Step 2: Initialize repository and create files
rm -rf ~/git_demo
mkdir ~/git_demo
cd ~/git_demo
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# Step 3: Stage and commit files
git add README.md
git add .
git status
git commit -m "Initial commit: Add README.md and app.js"
git status

# Step 4: Modify file, check diff, and commit again
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "Update README with lab summary"

# Step 5: View commit history
git --no-pager log
git --no-pager log --oneline
git --no-pager log --stat
