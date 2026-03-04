#!/bin/bash

# ---------------------------
# User & Permission Provisioning Automation Tool
# ---------------------------

CSV_FILE="users.csv"
SUMMARY_FILE="summary.log"

DRY_RUN=0
ROLLBACK=0

CREATED=()
SKIPPED=()
ERRORS=()

# ----------- Argument Parsing ----------
for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=1
            ;;
        --rollback)
            ROLLBACK=1
            ;;
        *)
            ;;
    esac
done

# ----------- Root Check ----------
if [[ $EUID -ne 0 ]]; then
    echo "This script must be run as root."
    exit 1
fi

# ----------- Rollback Function ----------
rollback() {
    while IFS=, read -r username group shell; do
        echo "Rolling back user: $username"
        if id "$username" &>/dev/null; then
            userdel -r "$username"
        fi
        if getent group "$group" &>/dev/null; then
            groupdel "$group"
        fi
        if [[ -d "/opt/projects/$username" ]]; then
            rm -rf "/opt/projects/$username"
        fi
    done < "$CSV_FILE"
    echo "Rollback completed."
    exit 0
}

# Execute rollback if flag is set
if [[ $ROLLBACK -eq 1 ]]; then
    rollback
fi

# ----------- Main Processing Loop ----------
while IFS=, read -r username group shell; do
    # Skip empty lines or header
    [[ -z "$username" || "$username" == "username" ]] && continue

    # Dry-run output
    if [[ $DRY_RUN -eq 1 ]]; then
        echo "[DRY-RUN] Would create group: $group"
        echo "[DRY-RUN] Would create user: $username with shell $shell"
        echo "[DRY-RUN] Would add $username to group $group"
        echo "[DRY-RUN] Would create directory: /opt/projects/$username"
        echo "[DRY-RUN] Would set owner to $username:$group and permissions 770"
        CREATED+=("$username")
        continue
    fi

    # ----------- Group Creation ----------
    if ! getent group "$group" >/dev/null; then
        if groupadd "$group"; then
            echo "Created group: $group"
        else
            echo "Error creating group: $group"
            ERRORS+=("$username")
            continue
        fi
    fi

    # ----------- User Creation ----------
    if ! id "$username" &>/dev/null; then
        if useradd -m -s "$shell" -G "$group" "$username"; then
            echo "Created user: $username"
            CREATED+=("$username")
        else
            echo "Error creating user: $username"
            ERRORS+=("$username")
            continue
        fi
    else
        echo "User $username already exists, skipping."
        SKIPPED+=("$username")
    fi

    # ----------- Project Directory ----------
    PROJECT_DIR="/opt/projects/$username"
    mkdir -p "$PROJECT_DIR"
    chown "$username:$group" "$PROJECT_DIR"
    chmod 770 "$PROJECT_DIR"

done < "$CSV_FILE"

# ----------- Summary Report ----------
echo "----------------------" > "$SUMMARY_FILE"
echo "User Provisioning Summary" >> "$SUMMARY_FILE"
echo "----------------------" >> "$SUMMARY_FILE"
echo "Created users: ${CREATED[*]}" >> "$SUMMARY_FILE"
echo "Skipped users: ${SKIPPED[*]}" >> "$SUMMARY_FILE"
echo "Errors: ${ERRORS[*]}" >> "$SUMMARY_FILE"

echo "Summary report saved to $SUMMARY_FILE"

