#!/bin/bash
set -e
touch sample_timestamp.txt
stat sample_timestamp.txt
sleep 1
touch sample_timestamp.txt
stat sample_timestamp.txt
