# Lab 2: Understanding Linux File Systems

![Level](https://img.shields.io/badge/level-beginner-brightgreen)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Ubuntu-E95420?logo=ubuntu&logoColor=white)

## Objectives

By the end of this lab, you will be able to:

- Identify and compare different Linux file system types (ext4, XFS, Btrfs).
- Use command-line tools (`df`, `mount`, `lsblk`) to inspect file systems.
- Create a Bash script to monitor and display file system usage.

## Prerequisites

- A Linux-based system (Ubuntu 20.04 or 22.04 LTS recommended).
- Basic familiarity with Linux terminal commands.
- `sudo` or root access (for certain commands).

> **Note:** The outputs shown in this lab are examples. Device names, sizes, UUIDs and dates will be different on your system.

## Lab Tasks

### Task 1: Research Linux File System Types

#### Subtask 1.1: Overview of Common File Systems

Linux supports multiple file systems. The most common are:

| File system | Description |
| --- | --- |
| **ext4** | Default for many distributions; offers journaling and backward compatibility |
| **XFS** | High-performance file system for large files, used in enterprise environments |
| **Btrfs** | Modern file system with features such as snapshots and checksums |

#### Subtask 1.2: Check Current File System

Run this command to identify your system's file system(s):

```bash
lsblk -f
```

**Example output:**

```text
NAME   FSTYPE LABEL UUID                                 MOUNTPOINT
sda
├─sda1 ext4         a1b2c3d4-5678-90ef-ab12-cdef34567890 /
└─sda2 swap         98765432-fedc-ba98-7654-3210fedcba98 [SWAP]
```

**Key concept:** The `FSTYPE` column shows the file system format of each partition.

### Task 2: Inspect File Systems Using CLI Tools

#### Subtask 2.1: Check Disk Space Usage

```bash
df -hT
```

**Flags explanation:**

- `-h`: Human-readable format (KB, MB, GB).
- `-T`: Display the file system type.

**Example output:**

```text
Filesystem     Type      Size  Used Avail Use% Mounted on
/dev/sda1      ext4       50G   15G   33G  32% /
```

#### Subtask 2.2: View Mounted File Systems

```bash
mount | grep "^/dev"
```

**Example output:**

```text
/dev/sda1 on / type ext4 (rw,relatime)
```

#### Subtask 2.3: List Block Devices

```bash
lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINT
```

**Troubleshooting tip:** If columns are cut off, widen your terminal window. To add the `FSTYPE` column to the default `lsblk` output instead, use `lsblk -o +FSTYPE`.

### Task 3: Create a File System Monitoring Script

#### Subtask 3.1: Script Creation

Create a file named `fs_monitor.sh` (also available as [`fs_monitor.sh`](fs_monitor.sh) in this folder):

```bash
#!/bin/bash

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
```

**Explanation:**

- `df -h --output=...` prints only the chosen columns; `grep -v` hides `tmpfs` and `loop` entries.
- `df -hP` uses the POSIX format, so each file system stays on a single line. `int($5)` converts the `Use%` column (for example `85%`) to the number `85` so it can be compared with 80. The `END` block prints `None` if no partition is above 80%.
- `df -i` shows inode usage. `int($5) > 0` keeps only file systems that have inodes in use (plus the header line).

#### Subtask 3.2: Make the Script Executable

```bash
chmod +x fs_monitor.sh
```

#### Subtask 3.3: Run the Script

```bash
./fs_monitor.sh
```

**Example output:**

```text
File System Monitoring Report
-----------------------------
Wed Jan 10 14:30:00 UTC 2024

1. Overall Disk Usage:
Filesystem     Type   Size Use% Mounted on
/dev/sda1      ext4    50G  32% /
/dev/sdb1      xfs    100G  45% /data

2. Partitions Over 80% Full:
/dev/sdc1 is 85% full

3. Inode Usage:
Filesystem     Inodes IUsed IFree IUse% Mounted on
/dev/sda1        1.2M   45K  1.1M    4% /
```

## Conclusion

In this lab, you:

1. Explored key Linux file systems and their characteristics.
2. Practiced essential commands for file system inspection.
3. Developed an automated monitoring script for system administration tasks.

## Next Steps

- Experiment with `mkfs` to create different file system types.
- Explore advanced Btrfs features such as subvolumes.
- Schedule your monitoring script with `cron` for regular checks.

**Final check:** Verify that all commands worked as expected and that your script output follows the format shown above.
