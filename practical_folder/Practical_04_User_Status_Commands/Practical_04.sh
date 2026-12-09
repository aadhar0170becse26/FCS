#!/bin/bash
echo "--- User identity and session ---"
whoami
id
id -un
id -u
id -g
id -G
who -H
who -b
tty

echo "--- System information ---"
uname -a
uname -s
uname -r
uname -m
uptime
uptime -p
uptime -s
free -h
free -m
hostname
hostname -I
date
date -u
date +"%Y-%m-%d %H:%M:%S"
cal
cal -3
cal -y

echo "--- Help ---"
man -f ls
help -d cd

echo "--- Privilege commands ---"
sudo -l
sudo -v

# history only works in an interactive shell, so run it manually:
#   history 3
#
# The commands below are interactive / disruptive - run them by hand:
#   su - <username>      switch user
#   sudo -i              root login shell
#   clear                clear the screen
#   reboot               restart the system
