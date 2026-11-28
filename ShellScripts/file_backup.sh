#!/bin/bash

echo "===== FILE BACKUP SCRIPT ====="

SOURCE="."
BACKUP="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$BACKUP" --exclude="./backup_*" "$SOURCE"

echo "Backup created successfully!"
echo "Backup file: $BACKUP"