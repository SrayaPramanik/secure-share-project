#!/bin/bash
source ./config.sh
source ./utils.sh

create_file() {
    user=$(current_user)
    home="$USERS_DIR/$user/home"

    read -p "Enter new file name: " file
    nano "$home/$file"

    echo "File saved in your home directory"
    log_action "$user created file $file"
}

send_file() {
    sender=$(current_user)
    home="$USERS_DIR/$sender/home"

    echo "Encrypted files in your home:"
    ls "$home" | grep ".enc"

    read -p "Enter encrypted file name to send: " file
    read -p "Send to user: " receiver

    if [ ! -f "$home/$file" ]; then
        echo "File not found"
        return
    fi

    if ! grep -q "^$receiver:" "$USERS_FILE"; then
        echo "Receiver does not exist"
        return
    fi

    cp "$home/$file" "$USERS_DIR/$receiver/inbox/"
    echo "File sent to $receiver"
    log_action "$sender sent $file to $receiver"
}

check_inbox() {
    user=$(current_user)
    echo "Inbox of $user:"
    ls "$USERS_DIR/$user/inbox"
}

read_file() {
    user=$(current_user)
    inbox="$USERS_DIR/$user/inbox"

    echo "Decrypted files you can read:"
    ls "$inbox" | grep -v ".enc"

    read -p "Enter file name to read: " file

    if [ ! -f "$inbox/$file" ]; then
        echo "File not found"
        return
    fi

    echo "--------- FILE CONTENT ---------"
    cat "$inbox/$file"
    echo "--------------------------------"

    log_action "$user read file $file"
}

