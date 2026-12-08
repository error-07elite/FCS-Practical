#!/bin/bash
set -e
workdir="$(mktemp -d)"
cd "$workdir"
pwd
mkdir -p lab/experiment/files
cd lab
pwd
cd ..
cd ~
cd "$workdir"
mkdir practice
cd practice
mkdir files
cd files
pwd
cd ..
rmdir files
cd ..
rmdir practice
rm -rf lab
