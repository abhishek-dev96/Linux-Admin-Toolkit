#!/bin/bash

cd "$(dirname "$0")" || exit 1

while true
do
    echo "================================"
    echo "      LINUX ADMIN TOOLKIT"
    echo "================================"
    echo "1. System Monitoring"
    echo "2. Generate System Report"
    echo "3. Create Backup"
    echo "4. Restore Backup"
    echo "5. View Backup Log"
    echo "6. View Restore Log"
    echo "7. Exit"

    read -p "Enter your choice: " choice || exit 0

    case $choice in
        1)
            ./monitor.sh
            ;;
        2)
            ./monitor.sh > reports/system_report.txt
            echo "Report Generated Successfully"
            ;;
        3)
            ./backup.sh
            ;;
        4)
            ./restore.sh
            ;;
        5)
            cat logs/backup.log
            ;;
        6)
            cat logs/restore.log
            ;;
        7)
            echo "Thank you for using Linux Admin Toolkit"
            exit 0
            ;;
        *)
            echo "Invalid Choice"
            ;;
    esac

    echo ""
 done
