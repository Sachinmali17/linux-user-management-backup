#!/bin/bash

while true
do
    echo "================================"
    echo "    LINUX MANAGEMENT SYSTEM"
    echo "================================"
    echo "1. Create User"
    echo "2. Delete User"
    echo "3. Create Group"
    echo "4. Delete Group"
    echo "5. Add User to Group"
    echo "6. Check User Details"
    echo "7. Create Backup"
    echo "8. Exit"
    echo "================================"

    read -p "Enter your choice: " choice || break

    case $choice in

    1)
        read -p "Enter username: " user

        if [[ ! "$user" =~ ^lab_[a-z0-9_]+$ ]]; then
            echo "Use lab_ prefix"
        elif id "$user" &>/dev/null; then
            echo "User already exists"
        else
            useradd -m "$user" && echo "User created successfully"
        fi
        ;;

    2)
        read -p "Enter username: " user

        if [[ "$user" =~ ^lab_[a-z0-9_]+$ ]]; then
            read -p "Type YES to delete: " confirm
            if [[ "$confirm" == "YES" ]]; then
                userdel "$user" && echo "User deleted successfully"
            fi
        else
            echo "Only lab_ users allowed"
        fi
        ;;

    3)
        read -p "Enter group name: " group

        if [[ "$group" =~ ^lab_[a-z0-9_]+$ ]]; then
            groupadd "$group" && echo "Group created successfully"
        else
            echo "Use lab_ prefix"
        fi
        ;;

    4)
        read -p "Enter group name: " group

        if [[ "$group" =~ ^lab_[a-z0-9_]+$ ]]; then
            read -p "Type YES to delete: " confirm
            if [[ "$confirm" == "YES" ]]; then
                groupdel "$group" && echo "Group deleted successfully"
            fi
        else
            echo "Only lab_ groups allowed"
        fi
        ;;

    5)
        read -p "Enter username: " user
        read -p "Enter group name: " group

        if [[ "$user" =~ ^lab_[a-z0-9_]+$ &&
              "$group" =~ ^lab_[a-z0-9_]+$ ]]; then
            usermod -aG "$group" "$user" &&
            echo "User added successfully"
        else
            echo "Use lab_ prefix"
        fi
        ;;

    6)
        read -p "Enter username: " user
        id -- "$user"
        ;;

    7)
        umask 077
        mkdir -p /root/backups || continue
        date_time=$(date +%Y-%m-%d_%H-%M-%S)
        file="/root/backups/backup_$date_time.tar.gz"

        if tar -czf "$file" -C /root devopsdata; then
            echo "Backup successful"
            echo "$file"
        else
            echo "Backup failed"
            rm -f "$file"
        fi
        ;;

    8)
        echo "Thank You"
        exit 0
        ;;

    *)
        echo "Invalid choice"
        ;;

    esac
done


