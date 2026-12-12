#!/bin/bash
# Lab 2 - File System Monitoring Script
# Prints disk usage, partitions over 80% full, and inode usage.

# Header
echo "File System Monitoring Report"
echo "-----------------------------"
date
echo

# Disk usage summary
echo "1. Overall Disk Usage:"
df -h --output=source,fstype,size,pcent,target | grep -v "tmpfs\|loop"

# Large partitions alert
echo -e "\n2. Partitions Over 80% Full:"
df -hP | awk 'NR>1 && int($5) > 80 {print $1 " is " $5 " full"; found=1} END {if (!found) print "None"}'

# Inode usage
echo -e "\n3. Inode Usage:"
df -i | awk 'NR==1 || int($5) > 0 {print}'
