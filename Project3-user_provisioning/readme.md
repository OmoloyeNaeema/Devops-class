Project 3: User & Permission Provisioning Automation Tool
 
**Objective:** Automates user creation, group assignment, project directories, and permissions from a CSV file.


## Features
- Reads users from `users.csv` (username, group, shell).
- Creates groups if they don’t exist.
- Creates users, assigns shells, adds users to groups.
- Creates project directories: `/opt/projects/<username>` with owner/group set and permissions `770`.
- Supports **dry-run** (`--dry-run`) to simulate actions.
- Supports **rollback** (`--rollback`) to undo changes.
- Generates a summary report (`summary.log`) with created, skipped, and error users.

## Sample CSV (`users.csv`)

```csv
username,group,shell
alice,dev,/bin/bash
bob,qa,/bin/bash
charlie,dev,/bin/zsh

##Usage

1 Navigate to the folder:

-cd project3_user_provisioning

-Make the script executable:chmod +x provision_users.sh

-Dry-run (safe simulation, recommended first):sudo ./provision_users.sh --dry-run

-Normal provisioning:sudo ./provision_users.sh

-Rollback changes:sudo ./provision_users.sh --rollback

##  Things to Notes

-Script must be run as root to create users and groups.

-Dry-run is useful to see what the script would do without making changes.

-Rollback safely removes all users, groups, and project directories created by the script.

-summary.log contains a list of Created, Skipped, and Error users.
