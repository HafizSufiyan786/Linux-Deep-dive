# Lab 1: Introduction to Linux Basic Commands

![Level](https://img.shields.io/badge/level-beginner-brightgreen)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Linux-FCC624?logo=linux&logoColor=black)

## Objectives

By the end of this lab, you will be able to:

- Understand and execute basic Linux commands (`ls`, `cd`, `pwd`, `mkdir`, `rmdir`, `rm`).
- Navigate directories and manage files efficiently.
- Write a simple Bash script to automate file and directory creation.

## Prerequisites

- A Linux-based operating system (for example Ubuntu, Fedora or Debian).
- Terminal access (`Ctrl+Alt+T` on many desktops, or search for "Terminal" in your applications).
- Basic familiarity with using a command-line interface (CLI).

## Lab Tasks

### Task 1: Learn Basic Linux Commands

#### Subtask 1.1: List Directory Contents (`ls`)

1. Open the terminal.
2. List the files and directories in the current folder:

   ```bash
   ls
   ```

   - **Expected outcome:** A list of files and directories in your current location.
   - **Explanation:** `ls` stands for "list" and displays the contents of the current directory.

3. View detailed information (permissions, owner, size, modification time):

   ```bash
   ls -l
   ```

   - **Explanation:** The `-l` flag selects the long listing format.

4. Show hidden files (names starting with a dot):

   ```bash
   ls -a
   ```

   - **Explanation:** The `-a` flag shows all entries, including hidden ones.

#### Subtask 1.2: Navigate Directories (`pwd` and `cd`)

1. Check your current directory:

   ```bash
   pwd
   ```

   - **Expected outcome:** The full path of your current directory (for example `/home/username`).
   - **Explanation:** `pwd` stands for "print working directory".

2. Navigate to your home directory:

   ```bash
   cd ~
   ```

   - **Explanation:** `~` is a shortcut for your home directory.

3. Move into a subdirectory (for example `Documents`):

   ```bash
   cd Documents
   ```

   - **Troubleshooting:** If the directory does not exist, you will see a "No such file or directory" error. Use `ls` to verify the name first.

4. Move up to the parent directory:

   ```bash
   cd ..
   ```

   - **Explanation:** `..` refers to the parent directory. (To jump back to the previous directory you were in, use `cd -`.)

#### Subtask 1.3: Create and Remove Directories (`mkdir`, `rmdir`, `rm`)

1. Create a new directory named `test_folder`:

   ```bash
   mkdir test_folder
   ```

   - **Expected outcome:** A new directory named `test_folder` is created.

2. Verify the creation:

   ```bash
   ls
   ```

3. Remove the directory (it must be empty):

   ```bash
   rmdir test_folder
   ```

   - **Explanation:** `rmdir` removes empty directories only.

4. Create the directory again, add a file inside it, and remove the directory together with its contents:

   ```bash
   mkdir test_folder
   touch test_folder/sample.txt
   rm -r test_folder
   ```

   - **Explanation:** `-r` (recursive) removes a directory and everything inside it.
   - **Warning:** This is irreversible, because deleted files do not go to a trash folder. Double-check the name before pressing Enter.

### Task 2: Practice Navigating and Managing Files

#### Subtask 2.1: Create and Delete Files

1. Create a file named `example.txt`:

   ```bash
   touch example.txt
   ```

   - **Explanation:** `touch` creates an empty file (or updates the timestamp of an existing one).

2. Delete the file:

   ```bash
   rm example.txt
   ```

#### Subtask 2.2: Copy and Move Files

1. Recreate `example.txt`:

   ```bash
   touch example.txt
   ```

2. Copy the file to a new name:

   ```bash
   cp example.txt example_copy.txt
   ```

3. Move the copy to a different directory (for example `Documents`):

   ```bash
   mv example_copy.txt ~/Documents/
   ```

   - **Troubleshooting:** If `~/Documents` does not exist, create it first with `mkdir -p ~/Documents`.

### Task 3: Write a Script to Automate File and Directory Creation

#### Subtask 3.1: Create a Bash Script

1. Open a text editor (for example `nano`):

   ```bash
   nano create_files.sh
   ```

2. Add the following code to the script (also available as [`create_files.sh`](create_files.sh) in this folder):

   ```bash
   #!/bin/bash
   # This script creates a directory and files inside it
   mkdir -p lab_files
   cd lab_files
   touch file1.txt file2.txt file3.txt
   echo "Files created successfully!"
   ```

   - **Explanation:**
     - `#!/bin/bash` specifies the interpreter.
     - `mkdir -p` creates the directory and does not report an error if it already exists.
     - `touch` creates multiple files in one command.
     - `echo` prints a message to the terminal.

3. Save and exit `nano`: press `Ctrl+O` then `Enter` to write the file, and `Ctrl+X` to exit.

4. Make the script executable:

   ```bash
   chmod +x create_files.sh
   ```

5. Run the script:

   ```bash
   ./create_files.sh
   ```

   - **Expected outcome:** The message `Files created successfully!` is printed, and a `lab_files` directory containing three empty files (`file1.txt`, `file2.txt`, `file3.txt`) is created.

6. Verify the result:

   ```bash
   ls lab_files
   ```

## Quick Reference

| Command | Purpose |
| --- | --- |
| `ls`, `ls -l`, `ls -a` | List contents, in long format, including hidden files |
| `pwd` | Print the current directory |
| `cd <dir>`, `cd ..`, `cd ~`, `cd -` | Change directory, go to parent, go home, go to previous |
| `mkdir <dir>`, `mkdir -p <dir>` | Create a directory (`-p` ignores existing ones) |
| `rmdir <dir>` | Remove an empty directory |
| `rm <file>`, `rm -r <dir>` | Remove a file, or a directory and its contents |
| `touch <file>` | Create an empty file |
| `cp <src> <dest>` | Copy a file |
| `mv <src> <dest>` | Move or rename a file |
| `chmod +x <file>` | Make a file executable |

## Conclusion

In this lab, you:

- Learned essential Linux commands (`ls`, `cd`, `pwd`, `mkdir`, `rmdir`, `rm`).
- Practiced navigating directories and managing files (`touch`, `cp`, `mv`).
- Created a Bash script to automate file and directory creation.

These skills are foundational for Linux system administration and will help you manage systems efficiently. Practice regularly to build confidence.

## Next Steps

Explore more advanced commands such as `grep`, `chmod` and `find`, and continue with scripting.
