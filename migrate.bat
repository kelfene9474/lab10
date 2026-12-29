@echo off
set /p MYSQL_PWD=Mot de passe MySQL root : 

mysqldump -u root -p%MYSQL_PWD% --no-create-info --insert-ignore universite_dev inscription --where="date_inscription > '2025-01-01'" > recent_ins.sql

mysql -u root -p%MYSQL_PWD% universite_prod < recent_ins.sql

mysql -u root -p%MYSQL_PWD% --batch --skip-column-names -e "SELECT CONCAT(etudiant_id,',',cours_id,',',note,',',date_inscription) FROM inscription;" universite_prod > ins.csv

echo Migration terminee
pause