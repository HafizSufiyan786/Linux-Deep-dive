# Linux Deep Dive

A collection of hands-on Linux labs, from basic commands to Bash scripting. Each lab has clear objectives, step-by-step tasks with expected outcomes, and a summary, so it can be followed on any Linux distribution (Ubuntu, Fedora, Debian and others).

![Linux](https://img.shields.io/badge/Linux-labs-FCC624?logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-scripting-4EAA25?logo=gnubash&logoColor=white)
![Labs](https://img.shields.io/badge/labs-5-blue)

## Table of Contents

| # | Lab | Level | Topics |
| --- | --- | --- | --- |
| 01 | [Introduction to Linux Basic Commands](labs/01-linux-basic-commands/) | Beginner | `ls`, `cd`, `pwd`, `mkdir`, `rmdir`, `rm`, `touch`, `cp`, `mv`, Bash scripting |
| 02 | [Understanding Linux File Systems](labs/02-linux-file-systems/) | Beginner | ext4, XFS, Btrfs, `lsblk`, `df`, `mount`, file system monitoring script |
| 03 | [Working with File Management Tools](labs/03-file-management-tools/) | Beginner | `cp`, `mv`, `rm`, `find`, `tar`, backup script |
| 04 | [Working with Text Files](labs/04-working-with-text-files/) | Beginner | `cat`, `grep`, `awk`, `sed`, log parsing script |
| 05 | [Managing Log Files in Linux](labs/05-managing-log-files/) | Beginner | `tail`, `less`, `grep`, log analysis script, `logrotate` |

More labs will be added here as they are completed.

## Repository Structure

```text
Linux-Deep-dive/
├── README.md
├── LAB_TEMPLATE.md
├── .gitignore
└── labs/
    ├── 01-linux-basic-commands/
    │   ├── README.md
    │   └── create_files.sh
    ├── 02-linux-file-systems/
    │   ├── README.md
    │   └── fs_monitor.sh
    ├── 03-file-management-tools/
    │   ├── README.md
    │   └── backup_script.sh
    ├── 04-working-with-text-files/
    │   ├── README.md
    │   └── log_parser.sh
    └── 05-managing-log-files/
        ├── README.md
        └── log_analyzer.sh
```

Every lab lives in its own numbered folder (`NN-short-name`) with a `README.md` describing the lab, plus any scripts or files it uses.

## How to Use This Repository

1. Clone the repository:

   ```bash
   git clone https://github.com/HafizSufiyan786/Linux-Deep-dive.git
   cd Linux-Deep-dive
   ```

2. Open a lab folder and follow its `README.md`.
3. Do the exercises in a scratch directory (for example `~/lab-practice`), not inside the cloned repository, so that commands like `rm -r` cannot affect your files here.

## Requirements

- A Linux-based operating system (Ubuntu, Fedora, Debian or similar).
- A terminal and a text editor such as `nano`.

## Adding a New Lab

Copy [`LAB_TEMPLATE.md`](LAB_TEMPLATE.md) into a new folder under `labs/` named `NN-short-name`, rename it to `README.md`, fill it in, and add a row to the table above.
