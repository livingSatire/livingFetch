#!/bin/bash

# livingFetch by livingSatire.
# Some code was from Stack Overflow. However, 100% human. :)

clear_mode="false"
brief_mode="false"
if [[ $1 == "-c" || $1 == "--clear" ||  $2 == "-c" || $2 == "--clear" ]]; then
    clear_mode="true"
fi
if [[ $1 == "-b" || $1 == "--brief" ||  $2 == "-b" || $2 == "--brief" ]]; then 
    brief_mode="true"
fi

if [[ $clear_mode == "true" ]]; then
    clear

fi

# I learned how to do colours in to do this.
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
BLACK='\033[0;30m'

echo -e "${BLACK}-------------"
echo -e "${BLUE}|livingFetch|"
echo -e "${BLACK}-------------"

if [[ $brief_mode == "false" ]]; then
    . /etc/os-release
    echo -e "${GREEN}OS: ${RED}$PRETTY_NAME"
    echo -e "${GREEN}kernel: ${RED}$(uname -r)"
    echo -e "${GREEN}Hostname: ${RED}$(uname --nodename)"
fi
echo -e "${GREEN}Uptime: ${RED}$(uptime -p)"
echo -e "${GREEN}Total ram: ${RED}$(grep -oP '^MemTotal:\s+\K\d+' /proc/meminfo | numfmt --from=auto --from-unit=1024 --to=iec)" # Part of this is from Stack Overflow
echo -e "${GREEN}Architecture: ${RED}$(uname -m)"
echo -e "${GREEN}CPU: ${RED}$(lscpu | sed -nr '/Model name/ s/.*:\s*(.*) @ .*/\1/p')" # Part of this is from Stack Overflow
echo ""
