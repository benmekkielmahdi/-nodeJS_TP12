#!/bin/bash
if [ -z "$1" ]; then
  echo "Usage: ./rollback.sh <commit_hash>"
  exit 1
fi

COMMIT=$1
cd /var/www/mon-app

# Vérification que le commit existe
if ! git cat-file -e $COMMIT; then
  echo "Le commit $COMMIT n'existe pas"
  exit 1
fi

# Sauvegarde du .env actuel
cp .env .env.backup

# Rollback au commit spécifié
git checkout $COMMIT

# Restauration du .env
cp .env.backup .env

# Réinstallation des dépendances
npm ci

# Redémarrage de l'application
pm2 reload ecosystem.config.js

echo "Rollback vers le commit $COMMIT effectué avec succès"
