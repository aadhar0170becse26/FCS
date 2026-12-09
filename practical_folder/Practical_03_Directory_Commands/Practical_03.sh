#!/bin/bash
cd ~

# Check current working directory (logical and physical)
pwd
pwd -L
pwd -P

# Create nested directories with permissions 755
mkdir -pv -m 755 app/build/logs/2026

# Navigate into and out of directories
cd app/build/logs/2026
pwd
cd ..
pwd
cd -
cd ~

# Safely remove empty nested directories
rmdir -pv app/build/logs/2026
