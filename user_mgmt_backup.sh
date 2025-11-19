#!/bin/bash
#
#Shell Script for User Management and Backup In Linux

#Function: Add user
#--------------------------------
add_user() {
	read -p "Enter username to add:" username
	sudo useradd "$username"
	sudo passwd "$username"
	echo "User '$username' added successfully!"
}

#-------------------------
# Function: Delete User
# ------------------------
delete_user() {
	read -p "Enter username to delete:" username
	sudo userdel -r "$username"
	echo "User '$username' delete successfully!"
}

#-------------------------
#Function: modify user
#-------------------------
modify_user() {
       read -p "Enter username to modify: " username

       if ! id "$username" &>/dev/null; then
           echo "Error: User '$username' does not exist!"
           return
       fi

       read -p "Enter new shell (e.g., /bin/bash): " shell

       sudo usermod -s "$shell" "$username"
       echo "user '$username' updated successfully!"
}

#----------------------------------
#Function: create group 
create_group() {
	read -p "Enter group name to create: " groupname
	sudo groupadd "$groupname"
	echo "Group '$groupname' created successfully!"
}

# -------------------------
# Function: Backup Directory
# -------------------------
backup_directory() {
    read -p "Enter directory path for backup: " dir

    if [ ! -d "$dir" ]; then
        echo "Directory does not exist!"
        return
    fi

    mkdir -p backups
    timestamp=$(date +"%F-%H-%M-%S")
    backup_file="backups/backup-$timestamp.tar.gz"

    tar -czvf "$backup_file" "$dir"
    echo "Backup created: $backup_file"
}

# -------------------------
# Main Menu
# -------------------------
while true; do
    echo "------------------------------------------"
    echo " User Management and Backup Script "
    echo "------------------------------------------"
    echo "1. Add User"
    echo "2. Delete User"
    echo "3. Modify User"
    echo "4. Create Group"
    echo "5. Backup Directory"
    echo "6. Exit"
    echo "------------------------------------------"

    read -p "Choose an option (1-6): " choice

    case $choice in
        1) add_user ;;
        2) delete_user ;;
        3) modify_user ;;
        4) create_group ;;
        5) backup_directory ;;
        6) echo "Exiting..."; exit ;;
        *) echo "Invalid option! Try again." ;;
    esac
done
