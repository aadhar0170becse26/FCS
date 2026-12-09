#!/bin/bash
# Step 1: Create and enter lab workspace
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

# Step 2: Create, copy, and rename files
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
ls -la

# Step 3: View file contents
cat -n primary.txt
head -n 5 /etc/passwd            # use "less /etc/passwd" manually (press q to exit)

# Step 4: Locate commands and descriptions
whereis ls
whatis cat
whatis less

# Step 5: Cleanup (the docx uses: rm -r -i ~/linux_lab, which asks for confirmation)
cd ~
rm -rf ~/linux_lab
