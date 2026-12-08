#!/bin/bash
set -e
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
git init
git config user.name "FCS Practical"
git config user.email "fcs-practical@example.com"
printf "Hello Git\n" > file.txt
git status
git add file.txt
git status
git commit -m "Initial commit"
git log
git log --oneline
printf "Second line\n" >> file.txt
git status
git add file.txt
git commit -m "Update file"
git log --oneline
