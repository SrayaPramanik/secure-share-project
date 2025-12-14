#!/bin/bash
source ./config.sh

init_system() {
    mkdir -p "$USERS_DIR" "$LOG_DIR"
    touch "$USERS_FILE" "$LOG_FILE"
}

log_action() {
    echo "$(date): $1" >> "$LOG_FILE"
}

add_user() {
    read -p "New username: " user
    read -p "New password: " pass

    if grep -q "^$user:" "$USERS_FILE"; then
        echo "User already exists"
        return
    fi

    echo "$user:$pass" >> "$USERS_FILE"

    mkdir -p "$USERS_DIR/$user/home"
    mkdir -p "$USERS_DIR/$user/inbox"
    chmod 700 "$USERS_DIR/$user"

    echo "User created successfully"
    log_action "User created: $user"
}

login_user() {
    read -p "Username: " user
    read -p "Password: " pass

    if grep -q "^$user:$pass$" "$USERS_FILE"; then
        echo "$user" > "$SESSION_FILE"
        echo "Login successful"
        log_action "Login: $user"
        return 0
    else
        echo "Invalid username or password"
        return 1
    fi
}

logout_user() {
    user=$(cat "$SESSION_FILE")
    rm -f "$SESSION_FILE"
    echo "Logged out"
    log_action "Logout: $user"
}

current_user() {
    cat "$SESSION_FILE"
}

