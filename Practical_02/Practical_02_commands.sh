#!/bin/bash
set -e
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
mkdir Documents
printf "Linux command practice\nSecond line\n" > file1.txt
ls
ls -l
ls -a
ls -lh
cp file1.txt file2.txt
cp file2.txt Documents/
mv file2.txt renamed.txt
cat file1.txt
less file1.txt
whereis ls
whatis ls
whatis cp
whatis mv
rm renamed.txt
