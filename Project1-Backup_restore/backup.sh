#!/bin/bash

LOGFILE="backup.log"


backup_directory() {

read -p "enter source directory:"  SOURCE
read -p "enter backup destination:" DEST

mkdir -p "$DEST"

TIME=$(date +"%Y-%m-%d_%H%M%S")
BACKUP_NAME="backup-$TIME.tar.gz"
tar -czf "$DEST/$BACKUP_NAME" "$SOURCE"

if [ $? -eq 0 ]

then 
   echo "$(date) | BACKUP SUCCESS" >> $LOGFILE
   echo "Backup successful"

else
  echo "$(date) | BACKUP FAILED" >> $LOGFILE
  echo "Backup failed"

fi
}


restore_directory() {
read -p "Enter backup directory: " BACKUP_DIR

mkdir -p "$BACKUP_DIR"
ls "$BACKUP_DIR"

read -p "Enter backup file name: " FILE

read -p "Enter restore destination: " RESTORE
mkdir -p" $RESTORE"

tar -xzf "$BACKUP_DIR/$FILE" -C "$RESTORE"

if [ $? -eq 0 ]
then 

echo "$(date) | RESTORE SUCCESS" >> $LOGFILE
echo "Restore successful."

else 
echo "$(date) | RESTORE FAILED" >> $LOGFILE
echo "Restore failed."
fi
}

while true; do

echo "1) Backup"
echo "2) Restore"
echo "3) Exit"

read -p "choose option: " CHOICE

case $CHOICE in
	1) backup_directory ;;
	2) restore_directory ;;
	3) exit 0 ;;
	*) echo "invalid option" ;;
esac

done
