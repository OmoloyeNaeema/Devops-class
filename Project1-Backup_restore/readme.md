Automated Backup & Restore Tool
 
**Objective:**Automates directory backup and allows restoration of previous backups.


## Features
- Prompt user for source directory and backup destination.
- Create compressed backup files: `backup-YYYY-MM-DD_HHMMSS.tar.gz`.
- Store backups in the chosen destination directory.
- Maintain `backup.log` with date, source, destination, and status.
- Menu options:
  1. Backup
  2. Restore
  3. Exit


## Usage

1. Navigate to the folder
	-cd project1_backup_restore
2. make the script executable 
	-chmod +x backup.sh
3. Run the script
	-./backup.sh
4. Follow the prompts:
	-Enter the source directory you want to backup.

	-Enter the backup destination directory.

	-Choose 1 to backup, 2 to restore, 3 to exit.
