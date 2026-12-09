#!/bin/bash
# BEFORE RUNNING:
#  1. Create an EMPTY repository named github-sync-demo on GitHub
#     (leave README, .gitignore and license unchecked).
#  2. Have a GitHub Personal Access Token ready - git asks for it as the
#     password when pushing over HTTPS.
GITHUB_USER="aadhar0170becse26"
REPO="github-sync-demo"
URL="https://github.com/$GITHUB_USER/$REPO.git"

# Step 2: Initialize and link local repository
rm -rf ~/$REPO
mkdir ~/$REPO
cd ~/$REPO
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "Initial project setup"
git branch -M main
git remote add origin "$URL"
git remote -v

# Step 3: Push local commits to GitHub
git push -u origin main

# Step 4: Clone repository into a second folder
cd ~
rm -rf ~/cloned_project
git clone "$URL" ~/cloned_project
cd ~/cloned_project
git --no-pager log --oneline

# Step 5: Edit in cloned copy and push
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "Update README from cloned copy"
git push

# Step 6: Pull updates into original folder
cd ~/$REPO
git pull origin main
cat README.md
git --no-pager log --oneline
