#!/bin/bash
# Part A (GUI): VirtualBox -> New -> VM name Ubuntu-Lab -> Linux /
#   Ubuntu (64-bit) -> 2048 MB RAM -> VDI, dynamically allocated disk
#   (~20 GB) -> Start with the Ubuntu ISO and install Ubuntu.
# Part B: run these commands inside the Ubuntu-Lab virtual machine.
cd ~

pwd
ls
mkdir -p lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
