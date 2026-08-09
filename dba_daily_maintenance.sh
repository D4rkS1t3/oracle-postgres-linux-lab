#!/bin/bash

BACKUP_DIR="/var/backups/db_backups"
LOG_FILE="/var/log/dba_maintenance.log"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p $BACKUP_DIR
chmod 777 $BACKUP_DIR

echo "=================================================================" >> $LOG_FILE
echo "======== START SKRYPTU UTRZYMANIE BAZ DANYCH $DATE ==============" >> $LOG_FILE
echo "=================================================================" >> $LOG_FILE

# --postgres

echo "[POSTGRES] Rozpoczecie wykonywania kopii zapasowej" >> $LOG_FILE

(cd /tmp && sudo -u postgres pg_dumpall) > "$BACKUP_DIR/pg_backup_$DATE.sql" 2>> $LOG_FILE

if [ $? -eq 0 ]; then
	echo "[POSTGRES] SUCCESS: Kopia zapasowa utworzona: pg_backup_$DATE.sql" >> $LOG_FILE
else
	echo "[POSTGRES] ERROR: Blad podczas tworzenia kopii zapasowej" >> $LOG_FILE
fi
# --oracle

echo "[ORACLE] Rozpoczecie wykonywania kopii zapasowej" >> $LOG_FILE

export ORACLE_HOME=/opt/oracle/product/21c/dbhomeXE
export ORACLE_SID=XE
export PATH=$PATH:$ORACLE_HOME/bin


expdp system/oracle DIRECTORY=BACKUP_DIR DUMPFILE=oracle_backup_$DATE.dmp LOGFILE=oracle_expdp_$DATE.log FULL=Y >> $LOG_FILE 2>&1

if [ $? -eq 0 ]; then
	echo "[ORACLE] SUCCESS: Wykonano kopie zapasowa do pliku oracle_backup_$DATE.dmp" >> $LOG_FILE
else
	echo "[ORACLE] ERROR: Blad wykonywania kopii zapasowej" >> $LOG_FILE
fi


#--- retencja usuwanie starych backupow

echo "[CLEANUP] Czyszczenie kopii zapasowych starszych niz 7 dni!" >> $LOG_FILE

find $BACKUP_DIR -type f \( -name "*.sql" -o -name "*.dmp" -o -name "*.log" \) -mtime +7 -exec rm {} \;

echo "== [KONIEC] Zakonczono proces utrzymaniowy. ===" >> $LOG_FILE
echo "" >> $LOG_FILE
