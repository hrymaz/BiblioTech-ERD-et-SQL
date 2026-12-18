# BiblioTech – Gestion d'une médiathèque

## 1. Présentation du projet

BiblioTech est un projet de conception et de gestion d'une base de données relationnelle pour une médiathèque.

Cette base de données permet de gérer :
- Les adhérents.
- Les ouvrages.
- Les catégories.
- Les prêts et les retours.
- Les relations entre les ouvrages et les catégories.

## 2. Technologies utilisées

- MySQL 8.4
- Docker
- SQL
- Git et GitHub

## 3. Structure du projet

```text
BiblioTech-ERD-et-SQL/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
│
├── docs/
│   ├── erd/
│   │   └── ERD.png
│   │
│   └── tests/
│       └── test-log.md
│
├── docker-compose.yml
├── .gitignore
└── README.md
```

## 4. Installation et configuration

### Prérequis

- Docker Desktop installé et démarré.
- Git installé.

### Étape 1 : Cloner le projet

```bash
git clone https://github.com/hrymaz/BiblioTech-ERD-et-SQL.git
cd BiblioTech-ERD-et-SQL
```

### Étape 2 : Démarrer Docker

```bash
docker compose up -d
```

### Étape 3 : Vérifier le conteneur

```bash
docker ps
```

## 5. Recréer la base de données

Le projet utilise trois scripts SQL :

- `schema.sql` : création des tables et des contraintes.
- `seed.sql` : insertion des données de test.
- `queries.sql` : requêtes SQL pour exploiter les données.

Exécuter les scripts dans cet ordre :

```bash
docker exec -i bibliotech-mysql mysql -u root -p bibliotech < database/schema.sql
```

```bash
docker exec -i bibliotech-mysql mysql -u root -p bibliotech < database/seed.sql
```

Pour exécuter les requêtes :

```bash
docker exec -it bibliotech-mysql mysql -u root -p bibliotech
```

Puis :

```sql
SOURCE database/queries.sql;
```

## 6. Modèle conceptuel et relationnel

Le diagramme ERD présente les entités, leurs attributs, les clés primaires, les clés étrangères et les relations entre les tables.

![Diagramme ERD](docs/erd/ERD.png)

## 7. Tests manuels

Les tests manuels sont documentés dans :

`docs/tests/test-log.md`

Ils permettent notamment de vérifier :
- L'unicité des emails.
- L'unicité des ISBN.
- Les valeurs par défaut.
- Les contraintes de clés étrangères.
- La contrainte sur le nombre d'exemplaires.

## 8. Requêtes SQL

Les requêtes sont disponibles dans :

`database/queries.sql`

Elles couvrent notamment :
- SELECT, WHERE, ORDER BY et LIMIT.
- INNER JOIN et LEFT JOIN.
- COUNT, SUM et AVG.
- GROUP BY et HAVING.

## 9. Gestion du projet

Le suivi de l'avancement des User Stories est réalisé à l'aide du tableau Kanban du projet.

**Lien Kanban :** À compléter avec le lien de votre tableau.

## 10. Auteur

**Mohamed Hrymaz**

Étudiant en développement web – YouCode / UM6P

**Projet : BiblioTech – Gestion d'une médiathèque** 