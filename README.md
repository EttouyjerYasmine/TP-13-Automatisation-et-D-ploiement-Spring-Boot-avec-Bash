# TP Spring Boot + Bash

## Résumé pédagogique

Ce TP guide la création d’une application Spring Boot et son automatisation avec des scripts Bash. L’objectif est d’apprendre à gérer le cycle de vie complet de l’application : compilation, lancement, vérification de santé, archivage des logs et déploiement (optionnel).

## Structure du projet

```
ens-springbash/
├── src/
│   ├── main/java/ma/ens/springbash/
│   └── main/resources/
├── pom.xml
├── scripts/
│   ├── run.sh
│   ├── stop.sh
│   ├── logs.sh
│   ├── healthcheck.sh
│   ├── archive_logs.sh
│   └── deploy_remote.sh
└── README.md
```

## Prérequis

* Java JDK 17+ installé
* Maven installé et configuré dans le PATH
* Git Bash (ou terminal compatible Bash)
* (Optionnel) Accès à un serveur distant pour le déploiement via SSH

## Scripts et leur rôle

| Script             | Description                                                      |
| ------------------ | ---------------------------------------------------------------- |
| `run.sh`           | Démarre l’application Spring Boot et crée les logs               |
| `stop.sh`          | Arrête l’application en recherchant le PID sur le port 8085      |
| `logs.sh`          | Affiche les logs de l’application en temps réel                  |
| `healthcheck.sh`   | Vérifie la disponibilité du service via `/actuator/health`       |
| `archive_logs.sh`  | Archive le dossier logs dans un fichier compressé daté           |
| `deploy_remote.sh` | Déploie l’application sur un serveur distant via SCP (optionnel) |

## Instructions d’utilisation

1. Donner les permissions d’exécution aux scripts :

```
chmod +x scripts/*.sh
```

2. Compiler le projet :

```
mvn package
```

3. Lancer l’application :

```
./scripts/run.sh
```

4. Vérifier les logs :

```
./scripts/logs.sh
```

5. Vérifier la santé du service :

```
./scripts/healthcheck.sh
```

6. Archiver les logs :

```
./scripts/archive_logs.sh
```

7. Arrêter l’application :

```
./scripts/stop.sh
```

8. (Optionnel) Déployer sur un serveur distant :

```
./scripts/deploy_remote.sh
```

## Notes

* `deploy_remote.sh` nécessite un serveur SSH accessible et configuré.
* Pour un test local complet, il est possible de se passer du déploiement distant.
* `/actuator/health` nécessite la dépendance Spring Boot Actuator activée dans `pom.xml` et exposée dans `application.properties`.


## Tester notre travail
-![1](https://github.com/user-attachments/assets/7c333f31-7881-41a8-87f3-d74b7aabe392)
