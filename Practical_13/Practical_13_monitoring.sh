#!/bin/bash
set -e
printf "CPU and process snapshot\n"
top -b -n 1 | head -n 20
printf "\nMemory statistics\n"
free -h
printf "\nVirtual memory statistics\n"
vmstat 2 5
if command -v htop >/dev/null 2>&1; then
    printf "\nhtop is installed; run htop separately for its interactive display.\n"
else
    printf "\nhtop is not installed.\n"
fi
if command -v iostat >/dev/null 2>&1; then
    printf "\nDisk and CPU statistics\n"
    iostat -x
else
    printf "\niostat is not installed. It is provided by the sysstat package.\n"
fi
