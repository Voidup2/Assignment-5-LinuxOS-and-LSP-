#!/bin/bash

SOURCE_DIR="/home/light/up_proj"
DEST_DIR="/home/light/Backups"
FILENAME="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

LOG_FILE="$DEST_DIR/backup.log"

mkdir -p $DEST_DIR
touch $LOG_FILE


log() {

    echo "$(date +'%Y-%m-%d %H:%M:%S') - $1" >> $LOG_FILE
}



echo "Starting backup of $SOURCE_DIR..."
log "--- Backup Started ---"
log "Source: $SOURCE_DIR"


tar -czf "$DEST_DIR/$FILENAME" "$SOURCE_DIR"


if [ $? -eq 0 ]; then

    echo "Backup complete: $DEST_DIR/$FILENAME"
    log "Backup successful: $DEST_DIR/$FILENAME"
else

    echo "ERROR: Backup FAILED! Check $LOG_FILE for details."
    log "ERROR: Backup FAILED! 'tar' exited with code $?"
    exit 1
fi


echo "Cleaning up old backups..."
log "Cleaning up backups older than 7 days."
find $DEST_DIR -name "backup_*.tar.gz" -mtime +7 -delete
echo "Cleanup complete."
log "Cleanup complete."
log "--- Backup Finished ---"
