# Lab 3: Working with File Management Tools

![Level](https://img.shields.io/badge/level-beginner-brightgreen)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Ubuntu-E95420?logo=ubuntu&logoColor=white)

## Objectives

By the end of this lab, you will be able to:

- Use the `cp`, `mv` and `rm` commands for basic file manipulation.
- Search for files efficiently using the `find` command.
- Automate file backups using the `tar` command in a shell script.

## Prerequisites

- A Linux-based system (Ubuntu 22.04 LTS or similar).
- Basic familiarity with the terminal.
- Permissions to create, modify and delete files in your home directory.

> **Tip:** Do this lab in a fresh, empty directory so the `find` and backup steps only see the files created here:
>
> ```bash
> mkdir ~/lab3 && cd ~/lab3
> ```

## Lab Tasks

### Task 1: File Manipulation with `cp`, `mv` and `rm`

#### Subtask 1.1: Copying Files with `cp`

1. Open a terminal.
2. Create a test file:

   ```bash
   echo "This is a test file." > testfile.txt
   ```

3. Copy the file to a new name:

   ```bash
   cp testfile.txt testfile_copy.txt
   ```

4. Verify the copy:

   ```bash
   ls
   ```

   - **Expected outcome:** Both `testfile.txt` and `testfile_copy.txt` appear in the directory.

#### Subtask 1.2: Moving and Renaming Files with `mv`

1. Rename `testfile_copy.txt` to `renamed_file.txt`:

   ```bash
   mv testfile_copy.txt renamed_file.txt
   ```

2. Move `renamed_file.txt` into a new directory:

   ```bash
   mkdir backup_folder
   mv renamed_file.txt backup_folder/
   ```

3. Verify the move:

   ```bash
   ls backup_folder/
   ```

   - **Expected outcome:** `renamed_file.txt` is now inside `backup_folder`.

#### Subtask 1.3: Deleting Files with `rm`

1. Delete `testfile.txt`:

   ```bash
   rm testfile.txt
   ```

2. Delete the `backup_folder` directory and its contents:

   ```bash
   rm -r backup_folder
   ```

   - **Expected outcome:** Both the file and the folder no longer appear in the `ls` output.
   - **Troubleshooting tip:** Use `rm -i` for interactive deletion (it asks before each removal) to avoid accidental file loss.

### Task 2: Searching for Files with `find`

#### Subtask 2.1: Basic File Search

1. Create sample files:

   ```bash
   touch file1.txt file2.log file3.txt
   ```

2. Search for all `.txt` files in the current directory:

   ```bash
   find . -name "*.txt"
   ```

   - **Expected outcome:** The output lists `./file1.txt` and `./file3.txt` (in any order).

#### Subtask 2.2: Advanced Search by Size

1. Create a large file (10 MB) for testing:

   ```bash
   dd if=/dev/zero of=largefile bs=1M count=10
   ```

2. Find files larger than 5 MB:

   ```bash
   find . -size +5M
   ```

   - **Expected outcome:** The output lists `./largefile`.
   - **Troubleshooting tip:** Add `-type f` to limit the results to files only (exclude directories).

### Task 3: Automating Backups with `tar`

#### Subtask 3.1: Create a Backup Script

1. Open a text editor and create `backup_script.sh` (also available as [`backup_script.sh`](backup_script.sh) in this folder):

   ```bash
   #!/bin/bash
   # Backup script for Lab 3
   BACKUP_DIR="./backups"
   SOURCE_DIR="."
   mkdir -p "$BACKUP_DIR"
   tar -czvf "$BACKUP_DIR/backup_$(date +%Y%m%d).tar.gz" "$SOURCE_DIR"/*.txt "$SOURCE_DIR"/*.log
   echo "Backup completed. Files saved in $BACKUP_DIR."
   ```

   - **Explanation:**
     - `mkdir -p` creates the backup directory if it does not exist.
     - `tar -czvf` creates (`c`) a gzip-compressed (`z`) archive, shows the files processed (`v`), and writes it to the file given with `f`.
     - `$(date +%Y%m%d)` adds today's date (for example `20260101`) to the archive name.
     - The variables are quoted so that paths containing spaces do not break the command.

2. Make the script executable:

   ```bash
   chmod +x backup_script.sh
   ```

3. Run the script:

   ```bash
   ./backup_script.sh
   ```

   - **Expected outcome:** A compressed `.tar.gz` file is created in the `backups` directory.

#### Subtask 3.2: Verify the Backup

1. List the backup file:

   ```bash
   ls backups/
   ```

2. Extract the backup into a separate test directory to verify it:

   ```bash
   mkdir /tmp/backup_test
   tar -xzvf backups/backup_*.tar.gz -C /tmp/backup_test
   ls /tmp/backup_test
   ```

   - **Expected outcome:** The extracted files match the original `.txt` and `.log` files (`file1.txt`, `file2.log`, `file3.txt`).
   - **Troubleshooting tip:** Use the `-v` (verbose) flag in `tar` to monitor the process.

## Conclusion

In this lab, you practiced essential file management tasks in Linux:

- Manipulated files using `cp`, `mv` and `rm`.
- Searched for files efficiently with `find`.
- Automated backups using a `tar` script.

## Next Steps

- Explore `rsync` for incremental backups.
- Learn about file permissions (`chmod`, `chown`) for secure management.

## Lab Cleanup

Delete all test files and directories:

```bash
rm -rf file*.txt file*.log largefile backups/ /tmp/backup_test
```

Run this only in the lab directory (for example `~/lab3`), because `rm -rf` deletes without asking.
