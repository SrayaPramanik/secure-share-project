#!/bin/bash
source ./utils.sh
source ./encrypt.sh
source ./share.sh

init_system

while true
do
    echo "----------------------"
    echo " Secure Share System "
    echo "----------------------"
    echo "1. Login"
    echo "2. Add User"
    echo "3. Exit"
    read -p "Choice: " ch

    case $ch in
        1)
            if login_user; then
                while true
                do
                    echo "----------------------"
                    echo "1. Create File"
                    echo "2. Encrypt File"
                    echo "3. Decrypt File"
                    echo "4. Send File"
                    echo "5. Check Inbox"
                    echo "6. Read Decrypted File"
                    echo "7. Logout"
                    read -p "Choice: " opt

                    case $opt in
                        1) create_file ;;
                        2) encrypt_file ;;
                        3) decrypt_file ;;
                        4) send_file ;;
                        5) check_inbox ;;
                        6) read_file ;;
                        7) logout_user; break ;;
                        *) echo "Invalid option" ;;
                    esac
                done
            fi
            ;;
        2) add_user ;;
        3) exit ;;
        *) echo "Invalid option" ;;
    esac
done

