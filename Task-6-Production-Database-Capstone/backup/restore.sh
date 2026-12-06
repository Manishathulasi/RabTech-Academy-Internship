
#!/bin/bash

# TASK 6: Database Restore Script
# Project: SaaS Management System
# Database: saas_management

DATABASE="saas_management"
BACKUP_DIR="$(dirname "$0")/backups"

# Check whether backup file is provided
if [ -z "$1" ]; then
    echo "Usage: ./restore.sh <backup_file.sql>"
    exit 1
fi

BACKUP_FILE="$1"

# Check whether backup file exists
if [ ! -f "$BACKUP_FILE" ]; then
    echo "Error: Backup file not found!"
    exit 1
fi

# Check MySQL command
if ! command -v mysql >/dev/null 2>&1; then
    echo "Error: MySQL client is not installed or not in PATH."
    exit 1
fi

echo "Starting database restoration..."

# Restore database
mysql --defaults-extra-file="$HOME/.my.cnf" < "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "Database restored successfully!"
else
    echo "Database restoration failed!"
    exit 1
fi

echo "Restoration process completed."
