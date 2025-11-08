#!/bin/bash
while true; do
    echo ""
    echo "================================="
    echo "  System Maintenance Suite"
    echo "================================="
    echo "1. Run System Backup"
    echo "2. Run System Update & Cleanup"
    echo "3. Monitor System Logs for Errors"
    echo "4. Exit"
    echo ""

read -p "Enter your choice (1-4): " choice
case $choice in
        1)
            echo "--- Running Backup Script ---"
            ./backup.sh
            ;;
        2)
            echo "--- Running Update Script ---"
            sudo ./update.sh
            ;;
        3)
            echo "--- Running Log Monitor Script ---"
            sudo ./monitor.sh
            ;;
        4)
            echo "Exiting."
            break
            ;;
        *)  echo "Invalid choice. Please enter a number between 1 and 4."
            ;;
     esac
echo "Press Enter to return to the menu..."
    read -r
done
