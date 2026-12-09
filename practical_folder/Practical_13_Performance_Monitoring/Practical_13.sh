#!/bin/bash
# Install the tools if needed
sudo apt update && sudo apt install -y htop sysstat

echo "===== top (one snapshot; run plain 'top' manually, q to exit) ====="
top -b -n 1 | head -n 20

echo "===== htop (interactive - run manually, F10 to exit) ====="
# htop

echo "===== vmstat ====="
vmstat
vmstat 2 3

echo "===== iostat ====="
iostat
iostat 2 3

echo "===== free ====="
free -h
