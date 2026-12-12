# Lab 4: Working with Text Files

![Level](https://img.shields.io/badge/level-beginner-brightgreen)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Linux-FCC624?logo=linux&logoColor=black)

## Objectives

By the end of this lab, you will be able to:

- Use `cat`, `grep`, `awk` and `sed` to process text files.
- Write a script to search for patterns in log files and process the output.
- Filter, replace and format text files using command-line tools.

## Prerequisites

- A Linux-based system (Ubuntu 22.04 LTS or similar).
- Basic familiarity with the command line.
- A text editor (for example `nano`, `vim` or `gedit`).

> **Tip:** Do this lab in a fresh directory, for example `mkdir ~/lab4 && cd ~/lab4`.

## Lab Tasks

### Task 1: Basic Text File Operations with `cat`, `grep`, `awk` and `sed`

#### Subtask 1.1: Viewing File Contents with `cat`

1. Open a terminal.
2. Create a sample text file named `sample.txt`:

   ```bash
   echo -e "Line 1\nLine 2\nLine 3\nError: File not found\nWarning: Low disk space" > sample.txt
   ```

   - **Explanation:** `echo -e` enables backslash escapes, so each `\n` becomes a new line. `>` writes the output to a file.

3. View the file contents using `cat`:

   ```bash
   cat sample.txt
   ```

   **Expected output:**

   ```text
   Line 1
   Line 2
   Line 3
   Error: File not found
   Warning: Low disk space
   ```

#### Subtask 1.2: Searching Text with `grep`

1. Search for lines containing "Error" in `sample.txt`:

   ```bash
   grep "Error" sample.txt
   ```

   **Expected output:**

   ```text
   Error: File not found
   ```

2. Use `grep -i` for a case-insensitive search:

   ```bash
   grep -i "warning" sample.txt
   ```

   **Expected output:**

   ```text
   Warning: Low disk space
   ```

#### Subtask 1.3: Text Processing with `awk`

1. Print the second column of `sample.txt` (columns are separated by spaces):

   ```bash
   awk '{print $2}' sample.txt
   ```

   **Expected output:**

   ```text
   1
   2
   3
   File
   Low
   ```

   - **Explanation:** `$2` is the second space-separated field of each line. For `Error: File not found` it is `File`, and for `Warning: Low disk space` it is `Low`.

#### Subtask 1.4: Text Replacement with `sed`

1. Replace "Error" with "Critical" in `sample.txt`:

   ```bash
   sed 's/Error/Critical/' sample.txt
   ```

   **Expected output:**

   ```text
   Line 1
   Line 2
   Line 3
   Critical: File not found
   Warning: Low disk space
   ```

   - **Explanation:** `s/old/new/` replaces the first match on each line. The original file is not changed, because `sed` only prints the result.

### Task 2: Script to Search and Process Log Files

#### Subtask 2.1: Create a Sample Log File

1. Generate a log file named `system.log`:

   ```bash
   echo -e "2023-10-01 10:00:01 INFO: System booted\n2023-10-01 10:05:23 ERROR: Disk full\n2023-10-01 10:10:45 WARNING: High CPU usage" > system.log
   ```

#### Subtask 2.2: Write a Script to Filter Logs

1. Create a script named `log_parser.sh` (also available as [`log_parser.sh`](log_parser.sh) in this folder):

   ```bash
   nano log_parser.sh
   ```

2. Add the following content:

   ```bash
   #!/bin/bash
   # Search for ERROR or WARNING in log file
   echo "Errors and Warnings in system.log:"
   grep -E "ERROR|WARNING" system.log
   ```

   - **Explanation:** `grep -E` enables extended regular expressions, so `ERROR|WARNING` matches lines containing either word.

3. Make the script executable:

   ```bash
   chmod +x log_parser.sh
   ```

4. Run the script:

   ```bash
   ./log_parser.sh
   ```

   **Expected output:**

   ```text
   Errors and Warnings in system.log:
   2023-10-01 10:05:23 ERROR: Disk full
   2023-10-01 10:10:45 WARNING: High CPU usage
   ```

### Task 3: Advanced Text Filtering and Formatting

#### Subtask 3.1: Filter Specific Columns with `awk`

1. Extract the timestamp and log level from `system.log`:

   ```bash
   awk '{print $1, $2, $3}' system.log
   ```

   **Expected output:**

   ```text
   2023-10-01 10:00:01 INFO:
   2023-10-01 10:05:23 ERROR:
   2023-10-01 10:10:45 WARNING:
   ```

2. Print only the message (everything from the fourth field onward):

   ```bash
   awk '{for (i=4; i<=NF; i++) printf "%s%s", $i, (i<NF ? " " : "\n")}' system.log
   ```

   **Expected output:**

   ```text
   System booted
   Disk full
   High CPU usage
   ```

   - **Explanation:** `NF` is the number of fields in the line. The loop prints fields 4 to `NF` separated by spaces.

#### Subtask 3.2: Replace Text in a File with `sed`

1. Replace "ERROR" with "CRITICAL" in `system.log` and save the result to a new file:

   ```bash
   sed 's/ERROR/CRITICAL/' system.log > system_updated.log
   ```

2. Verify the changes:

   ```bash
   cat system_updated.log
   ```

   **Expected output:**

   ```text
   2023-10-01 10:00:01 INFO: System booted
   2023-10-01 10:05:23 CRITICAL: Disk full
   2023-10-01 10:10:45 WARNING: High CPU usage
   ```

## Conclusion

In this lab, you learned how to:

- Use `cat`, `grep`, `awk` and `sed` for text processing.
- Write a script to filter and analyze log files.
- Perform advanced text filtering and formatting operations.

These skills are essential for Linux system administrators to efficiently manage and troubleshoot system logs and text files.

## Troubleshooting Tips

- If `grep` returns no results, check that the search term matches the case (use `-i` for a case-insensitive search).
- If `sed` replacements do not work, check for special characters in the text (use `\` to escape them).
- Make sure scripts have executable permissions (`chmod +x`).

## Next Steps

- Practice with larger log files (for example `/var/log/syslog` on Ubuntu).
- Explore regular expressions for advanced `grep` and `sed` usage.
