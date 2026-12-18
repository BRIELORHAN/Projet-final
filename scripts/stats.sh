#!/bin/bash
# stats.sh : analyse la fréquentation du site à partir du journal du conteneur Docker.
# Usage : ./scripts/stats.sh [nom-du-conteneur]   (par défaut : site)

# Nom du conteneur : le premier argument s'il existe, sinon "site"
CONTENEUR="${1:-site}"

# Vérifie que le conteneur existe (sinon message clair et arrêt avec le code 1)
if ! docker inspect "$CONTENEUR" > /dev/null 2>&1; then
  echo "Erreur : le conteneur '$CONTENEUR' n'existe pas. Lancez d'abord ./scripts/deploy.sh"
  exit 1
fi

# Lit le journal du conteneur, écarte les messages d'erreur d'Apache (2>/dev/null)
# et ne garde que les lignes de requêtes (celles qui contiennent "HTTP/")
JOURNAL=$(docker logs "$CONTENEUR" 2>/dev/null | grep 'HTTP/')

# Si le journal est vide, le site n'a reçu aucune visite : message clair et arrêt avec le code 1
if [ -z "$JOURNAL" ]; then
  echo "Erreur : le conteneur '$CONTENEUR' n'a reçu aucune visite."
  exit 1
fi

# Nombre de requêtes : une ligne du journal = une requête
NB_REQUETES=$(echo "$JOURNAL" | wc -l)

# Nombre d'erreurs 404 : le champ 9 est le code de réponse, on compte ceux égaux à 404
NB_404=$(echo "$JOURNAL" | cut -d' ' -f9 | grep -c '^404$')

# IP la plus active : champ 1, on trie, on compte les doublons (uniq -c),
# on classe du plus grand au plus petit, on garde la première ligne,
# on retire les espaces du début (sed), puis on prend le 2e champ (l'IP)
IP_ACTIVE=$(echo "$JOURNAL" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1 | sed 's/^ *//' | cut -d' ' -f2)

# Page la plus demandée : même méthode avec le champ 7 (la page)
PAGE_ACTIVE=$(echo "$JOURNAL" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -1 | sed 's/^ *//' | cut -d' ' -f2)

# Affiche le bilan
echo "Requêtes : $NB_REQUETES"
echo "Erreurs 404 : $NB_404"
echo "IP la plus active : $IP_ACTIVE"
echo "Page la plus demandée : $PAGE_ACTIVE"