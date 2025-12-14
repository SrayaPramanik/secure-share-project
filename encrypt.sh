#!/bin/bash
source ./config.sh
source ./utils.sh

encrypt_file() {
    user=$(current_user)
    home="$USERS_DIR/$user/home"

    echo "Files in your home directory:"
    ls "$home"

    read -p "Enter file name to encrypt: " file

    if [ ! -f "$home/$file" ]; then
        echo "File not found"
        return
    fi

    openssl enc -"$ENC_METHOD" -salt -pbkdf2 -iter 10000 \
        -in "$home/$file" -out "$home/$file.enc"

    echo "File encrypted: $file.enc"
    log_action "$user encrypted file $file"
}

decrypt_file() {
    read -p "Encrypted file path: " file

    if [ ! -f "$file" ]; then
        echo "File not found"
        return
    fi

    openssl enc -d -"$ENC_METHOD" -pbkdf2 -iter 10000 \
        -in "$file" -out "${file%.enc}"

    echo "File decrypted"
    log_action "Decrypted file $file"
}

