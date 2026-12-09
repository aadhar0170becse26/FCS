#!/bin/bash
# Step 1: Directory navigation
pwd
ls
ls -l
ls -la
cd /tmp
pwd
cd ~

# Step 2: Create directory structure and files
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# Step 3: Copy, move, and rename files
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# Step 4: View file contents
cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
head -n 3 /etc/passwd
tail -n 3 /etc/passwd
# less /etc/services        (interactive - run manually, press q to quit)

# Step 5: Obtain command help
whatis cp
whatis ls
cp --help | head -n 15
# man mkdir                 (interactive - run manually)
man -k "directory" | head -n 10

# Step 6: Cleanup
cd ~
rm -f ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
rm -rf ~/cli_lab
