#!/bin/bash
# Lab 1 - Introduction to Linux Basic Commands
# This script creates a directory named lab_files and three empty files inside it.

mkdir -p lab_files
cd lab_files || exit 1
touch file1.txt file2.txt file3.txt
echo "Files created successfully!"
