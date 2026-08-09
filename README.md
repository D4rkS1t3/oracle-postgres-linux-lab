# Oracle Linux Database Environment & Automation Lab

Projekt przedstawia proces budowy oraz automatyzacji testowego środowiska bazodanowego opartego na systemie **Oracle Linux 8.10** w środowisku wirtualnym (VirtualBox).

## Zawartość repozytorium
* `dba_daily_maintenance.sh` - Skrypt w języku Bash automatyzujący wykonywanie codziennych kopii zapasowych (pg_dumpall dla PostgreSQL oraz Data Pump expdp dla Oracle DB), generowanie logów operacyjnych oraz czyszczenie plików starszych niż 7 dni.
* `Dokumentacja_Projektu.pdf` - Pełny poradnik krok po kroku zawierający instrukcję instalacji systemu, konfigurację sieci, wdrożenie silników bazodanowych oraz harmonogramowanie zadań w cron.

## Główne elementy środowiska
* **System operacyjny:** Oracle Linux 8.10
* **Silniki baz danych:** Oracle Database 21c XE, PostgreSQL 16
* **Automatyzacja:** Skrypt Bash podpięty pod harmonogram `cron` (wykonywany codziennie o 2:00 w nocy)
* **Wirtualizacja:** VirtualBox + Guest Additions (zoptymalizowana wydajność graficzna i sieciowa)
