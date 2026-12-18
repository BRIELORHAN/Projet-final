# Projet final : découvrir le Bénin

Site web pour les touristes qui veulent découvrir le Bénin : activités et visites, hôtels, restaurants, loisirs et infos pratiques. Le site est livré dans une image Docker et déployé sur un serveur Linux avec deux scripts bash écrits par l'équipe.

## L'équipe

| Membre | Rôle |
|---|---|
| Orhan VODOUNOU | Générer le site, README |
| Briel VEGBA | Dockerfile et `.dockerignore` |
| Briel VEGBA  | `scripts/deploy.sh` |
| Orhan VODOUNOU| `scripts/stats.sh` |

 · Organisation GitHub : `BRIELORHAN`

## Structure du dépôt

```
projet-final/
├── Dockerfile
├── .dockerignore
├── README.md
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
└── site/
    ├── index.html
    └── style.css
```

## Installer sur un serveur neuf

Prérequis : Ubuntu (WSL ou Multipass) avec Git et Docker installés. 
Vérification :

```bash
git --version
docker --version
```

### 1. Cloner le dépôt

```bash
mkdir -p ~/serveur
cd ~/serveur
git clone https://github.com/BRIELORHAN/Projet-final.git projet-final
cd projet-final
```

Vérifiez que les scripts sont exécutables :

```bash
ls -l scripts/
```

Chaque script doit afficher `-rwxr-xr-x`.

### 2. Déclarer le domaine local

```bash
echo "127.0.0.1 projet-final.test" | sudo tee -a /etc/hosts
```

### 3. Premier déploiement

```bash
./scripts/deploy.sh
```

### 4. Vérifier

```bash
curl http://projet-final.test:8081
```

Le HTML du site doit s'afficher. Dans un navigateur, ouvrez `http://projet-final.test:8081`.

## Les scripts

### `scripts/deploy.sh`

Met à jour le site en une commande :

1. se place dans le dépôt et récupère les dernières modifications (`git pull`) ;
2. reconstruit l'image Docker `projet-final` ;
3. remplace le conteneur `site`, publié sur le port 8081 ;
4. vérifie avec `curl` que le site répond, puis affiche « Déploiement réussi », ou un message d'échec et `exit 1`.

```bash
./scripts/deploy.sh
```

### `scripts/stats.sh`

Analyse la fréquentation du site à partir du journal du conteneur (`docker logs site`) et affiche :

- le nombre de requêtes ;
- le nombre d'erreurs 404 ;
- l'IP la plus active ;
- la page la plus demandée.

Si le conteneur n'existe pas ou n'a reçu aucune visite, le script affiche un message clair et s'arrête avec `exit 1`.

```bash
./scripts/stats.sh
```

## Docker

Le `Dockerfile` part de l'image officielle `php:8.4-apache`, copie uniquement le dossier `site/` dans `/var/www/html/` et documente le port 80. Le `.dockerignore` écarte `.git` de l'image.

Commandes manuelles, équivalentes à `deploy.sh` :

```bash
docker build -t projet-final .
docker rm -f site
docker run -d --name site -p 8081:80 projet-final
```

## Méthode de travail

- Une issue par tâche, attribuée à un membre.
- Une branche par issue, nommée `type/numero-description` (par exemple `feat/3-script-deploy`).
- Des commits au format `type: description` (`feat:`, `fix:`, `docs:`).
- Une pull request avec `Closes #numero`, un relecteur, une demande de modification, une correction, puis une approbation.
- Fusion en **Squash and merge** uniquement. Les branches fusionnées sont supprimées automatiquement.
- Le ruleset sur `main` bloque les push directs et exige au moins une approbation.

## Captures d'écran du projet

### 1. Déploiement réussi

Cette capture montre l'exécution réussie du script de déploiement.

![Déploiement réussi](docs/capture-deploy.png)

### 2. Statistiques du projet

Cette capture présente les statistiques générées par le script.

![Statistiques](docs/capture-stats.png)

### 3. Test CURL

Cette capture montre la réponse du serveur après une requête CURL.

![Réponse CURL](docs/capture-curl.png)


