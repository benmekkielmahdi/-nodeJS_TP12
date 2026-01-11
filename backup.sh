#!/bin/bash
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="/home/deploy/backups"

# Création du dossier de sauvegarde
mkdir -p $BACKUP_DIR

# Sauvegarde des fichiers de l'application
tar -czf $BACKUP_DIR/app_$TIMESTAMP.tar.gz -C /var/www/mon-app .

# Conservation des 5 dernières sauvegardes seulement
ls -t $BACKUP_DIR/app_*.tar.gz | tail -n +6 | xargs -r rm

echo "Sauvegarde terminée: $BACKUP_DIR/app_$TIMESTAMP.tar.gz"
