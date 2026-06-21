# Apache Pig — Transformation de données sur Hadoop

Démo de transformation de données avec Apache Pig, exécutée via Docker en mode local (sans cluster Hadoop complet).

## Contexte

Ce projet illustre comment Apache Pig simplifie la transformation de données à grande échelle. Au lieu d'écrire des dizaines de lignes de Java MapReduce, on écrit quelques lignes de Pig Latin, et Pig génère les jobs MapReduce automatiquement.

## Structure du projet

```
apache-pig-demo/
├── data/
│   ├── sales.csv          # Données de ventes brutes
│   └── catalog.csv        # Référentiel produit → catégorie
├── scripts/
│   ├── filter_data.pig     # LOAD + FILTER
│   ├── aggregate_data.pig  # GROUP + agrégation
│   └── join_data.pig       # JOIN (enrichissement)
├── .gitignore
└── README.md
```

## Prérequis

- Docker Desktop installé et lancé

Aucune installation locale de Java ou de Pig n'est nécessaire — tout tourne dans le conteneur.

## Lancer la démo

Depuis la racine du projet (`apache-pig-demo/`), démarrer le conteneur avec les dossiers `data/` et `scripts/` montés :

```bash
docker run -it --rm ^
  -v "%cd%/data:/data" ^
  -v "%cd%/scripts:/scripts" ^
  jhnstrk/pig:latest bash
```

> Sous PowerShell, remplacer `^` par les backticks ` `` ` en fin de ligne, ou écrire la commande sur une seule ligne.

Une fois dans le conteneur, exécuter chaque script :

```bash
pig -x local /scripts/filter_data.pig
pig -x local /scripts/aggregate_data.pig
pig -x local /scripts/join_data.pig
```

## Ce que chaque script démontre

| Script | Concept Pig Latin | Résultat |
|---|---|---|
| `filter_data.pig` | `LOAD`, `FILTER`, `FOREACH GENERATE` | Ventes > 500 MAD, colonnes filtrées |
| `aggregate_data.pig` | `GROUP BY`, `COUNT`, `SUM`, `ORDER BY` | Chiffre d'affaires par ville, trié |
| `join_data.pig` | `JOIN`, `::` (désambiguïsation) | Ventes enrichies avec la catégorie produit |

## Mode local vs cluster réel

Cette démo utilise `pig -x local`, qui exécute le moteur Pig réel (parsing, optimisation, exécution) sur une seule machine, sans HDFS ni cluster YARN. C'est la méthode standard pour développer et tester des scripts Pig avant un déploiement sur un vrai cluster Hadoop.
