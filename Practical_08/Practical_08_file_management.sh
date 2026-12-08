#!/bin/bash
set -e
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
pwd
ls
mkdir lab_files
cd lab_files
touch file1.txt file2.txt
echo "Linux command line" > file1.txt
echo "Second line" >> file1.txt
cat file1.txt
nl file1.txt
cp file1.txt file3.txt
mv file2.txt renamed.txt
chmod 644 file1.txt
ls -l
stat file1.txt
rm file1.txt renamed.txt file3.txt
cd ..
rmdir lab_files
