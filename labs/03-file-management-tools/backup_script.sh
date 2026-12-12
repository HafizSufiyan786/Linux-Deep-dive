#!/bin/bash
# Lab 3 - Backup script
# Creates a compressed archive of all .txt and .log files in the current directory.

BACKUP_DIR="./backups"
SOURCE_DIR="."

mkdir -p "$BACKUP_DIR"
tar -czvf "$BACKUP_DIR/backup_$(date +%Y%m%d).tar.gz" "$SOURCE_DIR"/*.txt "$SOURCE_DIR"/*.log
echo "Backup completed. Files saved in $BACKUP_DIR."
