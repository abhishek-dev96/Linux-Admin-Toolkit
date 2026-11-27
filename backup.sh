#!/bin/bash

cd "$(dirname "$0")"  || exit 1

echo "=====BACKUP AUTOMATION======"

SOURCE="sample_data/StudentFiles"
DEST="backups"

DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$DEST" logs

BACKUP="$DEST/StudentFiles_$DATE.tar.gz"

if tar -czf "$BACKUP" "$SOURCE"
then
    echo "Backup Created Successfully"
    echo "Backup File: $BACKUP"
    echo "$(date): Backup Successful" >> logs/backup.log
else
    echo "Backup Failed"
    exit 1
fi
