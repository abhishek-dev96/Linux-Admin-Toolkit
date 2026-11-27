#!/bin/bash

cd "$(dirname "$0")"  || exit 1

echo "===== RESTORE AUTOMATION ======"

BACKUP=$(ls -t backups/*.tar.gz 2>/dev/null  | head -n 1)

if [ -z  "$BACKUP"  ]
then
    echo "NO Backup Found"
    exit 1
fi

mkdir -p restored logs

if tar -xzf "$BACKUP" -C restored
then
    echo "Restore Completed Successfully"
    echo "Restored From: $BACKUP"
    echo "$(date): Restore Successful" >> logs/restore.log
else
    echo "Restore Failed"
    exit 1
fi
