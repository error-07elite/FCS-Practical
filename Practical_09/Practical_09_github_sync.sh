#!/bin/bash
set -e
if [ -z "${REMOTE_URL:-}" ]; then
    printf "Set REMOTE_URL to your empty GitHub repository URL before running this script.\n"
    printf 'Example: REMOTE_URL="https://github.com/USERNAME/REPOSITORY.git" bash Practical_09_github_sync.sh\n'
    exit 1
fi
workdir="$(mktemp -d)"
cd "$workdir"
git init
git config user.name "FCS Practical"
git config user.email "fcs-practical@example.com"
printf "My GitHub project\n" > README.md
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin "$REMOTE_URL"
git remote -v
git push -u origin main
printf "Updated content\n" >> README.md
git add README.md
git commit -m "Update README"
git push
