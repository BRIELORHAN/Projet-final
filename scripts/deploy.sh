
#!/bin/bash

# Se placer dans le dépôt
cd "$(dirname "$0")/.." || exit 1

# Récupérer les dernières modifications
git pull || exit 1

# Reconstruire l'image Docker
docker build -t projet-final . || exit 1

# Supprimer l'ancien conteneur
docker rm -f site 2>/dev/null || true

# Lancer le nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final || exit 1

# Vérifier que le site répond
if curl -fsS http://<votre-equipe>.test:8081; then
    echo "Déploiement réussi"
else
    echo "Échec du déploiement"
    exit 1
fi
