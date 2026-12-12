# Lab 5: Managing Log Files in Linux

![Level](https://img.shields.io/badge/level-beginner-brightgreen)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Ubuntu-E95420?logo=ubuntu&logoColor=white)

## Objectives

By the end of this lab, you will be able to:

- View and filter log files using commands like `tail`, `cat`, `less` and `grep`.
- Automate log analysis by writing a Bash script to scan for errors.
- Configure log rotation using `logrotate` to manage log file size and retention.

## Prerequisites

- A Linux-based system (Ubuntu 22.04 LTS or another Debian-based distribution recommended).
- Basic familiarity with the Linux command line.
- `sudo` or root access for the log rotation configuration.

> **Note:** This lab uses `/var/log/syslog`, which exists on Ubuntu and Debian. On RHEL-family systems (Rocky Linux, AlmaLinux, Fedora) the equivalent file is `/var/log/messages`. If you get "Permission denied", run the command with `sudo`.

## Lab Tasks

### Task 1: Viewing and Filtering Log Files

#### Subtask 1.1: View Logs with `cat`, `less` and `tail`

1. **Using `cat`**

   Open a terminal and run:

   ```bash
   cat /var/log/syslog
   ```

   - **Expected outcome:** The entire content of `/var/log/syslog` is displayed.
   - **Tip:** Use `cat` for small log files. For large files, prefer `less` or `tail`.

2. **Using `less`**

   Run:

   ```bash
   less /var/log/syslog
   ```

   - **Expected outcome:** The log opens in a scrollable interface. Press `q` to exit.
   - **Tip:** Press `/` and type a keyword to search (for example `/error`), then press `n` to jump to the next match.

3. **Using `tail`**

   To view the last 10 lines:

   ```bash
   tail /var/log/syslog
   ```

   To follow new log entries in real time:

   ```bash
   tail -f /var/log/syslog
   ```

   - **Expected outcome:** New log entries appear as they are written. Press `Ctrl+C` to stop.

#### Subtask 1.2: Filter Logs with `grep`

1. Search for "error" in `/var/log/syslog`:

   ```bash
   grep -i "error" /var/log/syslog
   ```

   - **Expected outcome:** Lines containing "error" (case-insensitive) are displayed.
   - **Tip:** Use `-A 2` to show 2 lines after each match:

     ```bash
     grep -i -A 2 "error" /var/log/syslog
     ```

### Task 2: Automate Log Analysis with a Bash Script

#### Subtask 2.1: Create a Script to Scan for Errors

1. Create a file named `log_analyzer.sh` (also available as [`log_analyzer.sh`](log_analyzer.sh) in this folder):

   ```bash
   nano log_analyzer.sh
   ```

2. Add the following script:

   ```bash
   #!/bin/bash
   LOG_FILE="/var/log/syslog"
   ERROR_KEYWORDS=("error" "failed" "warning")

   echo "Scanning $LOG_FILE for errors..."
   for keyword in "${ERROR_KEYWORDS[@]}"; do
       echo "=== $keyword ==="
       grep -i "$keyword" "$LOG_FILE"
   done
   ```

   - **Explanation:** The script stores the keywords in an array and runs `grep -i` for each one, printing a heading before each group of matches.

3. Save the file and make it executable:

   ```bash
   chmod +x log_analyzer.sh
   ```

4. Run the script:

   ```bash
   ./log_analyzer.sh
   ```

   - **Expected outcome:** The script prints lines containing "error", "failed" or "warning", grouped under a heading for each keyword.
   - **Troubleshooting:** Make sure the script has execute permission (`chmod +x`). If you see "Permission denied" for the log file, run `sudo ./log_analyzer.sh`.

### Task 3: Configure Log Rotation with `logrotate`

#### Subtask 3.1: Create a Custom Log Rotation Policy

1. Create a sample log file with some content (`logrotate` skips empty or missing files because of the `notifempty` and `missingok` options used below):

   ```bash
   echo "Sample log entry" | sudo tee /var/log/myapp.log
   ```

2. Create a configuration file for the sample log:

   ```bash
   sudo nano /etc/logrotate.d/myapp
   ```

3. Add the following rules:

   ```text
   /var/log/myapp.log {
       daily
       rotate 7
       compress
       missingok
       notifempty
       create 0640 root adm
   }
   ```

   - **Explanation:**
     - `daily`: Rotate the log every day.
     - `rotate 7`: Keep 7 rotated logs.
     - `compress`: Compress old logs (for example `.gz`).
     - `missingok`: Do not report an error if the log file is missing.
     - `notifempty`: Do not rotate the log if it is empty.
     - `create 0640 root adm`: Create a new log file after rotation with these permissions, owner `root` and group `adm`.

4. Test the configuration:

   ```bash
   sudo logrotate -d /etc/logrotate.d/myapp
   ```

   - **Expected outcome:** Debug output shows the rotation plan. No changes are made (`-d` means debug mode).

5. Force a rotation:

   ```bash
   sudo logrotate -vf /etc/logrotate.d/myapp
   ```

   - **Expected outcome:** The log is rotated, because `/var/log/myapp.log` exists and is not empty.

6. Verify the result:

   ```bash
   ls -l /var/log/myapp*
   ```

   - **Expected outcome:** A new, empty `myapp.log` and a compressed rotated file such as `myapp.log.1.gz`.

## Lab Cleanup

Remove the files created in this lab:

```bash
sudo rm -f /var/log/myapp.log* /etc/logrotate.d/myapp
```

## Conclusion

In this lab, you learned to:

- View and filter logs using `cat`, `less`, `tail` and `grep`.
- Automate error detection with a Bash script.
- Configure log rotation to manage log file size and retention.

These skills are critical for Linux system administrators to maintain and troubleshoot systems efficiently.

## Next Steps

- Explore advanced `grep` options such as `-B` (lines before a match) and `-C` (lines of context).
- Extend the Bash script to email alerts for critical errors.
- Experiment with `logrotate` options such as `size` (rotate by size) or `postrotate` scripts.
