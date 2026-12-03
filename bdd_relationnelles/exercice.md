# Exercice : Gestion d’une bibliothèque universitaire

## Objectif
Modéliser le schéma relationnel d’une base de données permettant de gérer les emprunts de livres dans une bibliothèque universitaire.

---

## Contexte
Une bibliothèque souhaite suivre les livres disponibles, les étudiants qui les empruntent, et les dates d’emprunt et de retour. Elle veut aussi connaître les auteurs des livres et les cursus auxquels les étudiants appartiennent.

---

## Données à modéliser

Entités principales (à compléter : seuls les premiers attributs sont donnés)
- Livre
  - id (clé primaire)
  - titre
  - annee_publication
  - auteur_id (clé étrangère vers Auteur)

- Auteur
  - id (clé primaire)
  - ...

- Etudiant
  - id (clé primaire)
  - ...

- Cursus
  - id (clé primaire)
  - ...

- Emprunt
  - id (clé primaire)
  - ...

> Conseil : pas d’accents ni d’espaces dans les noms de tables et de colonnes (`annee_publication` et non `année_publication`).

---

## Relations à représenter
- Un auteur peut avoir écrit plusieurs livres (relation un-à-plusieurs).
- Un étudiant peut emprunter plusieurs livres et un livre peut être emprunté par plusieurs étudiants au fil du temps (relation plusieurs-à-plusieurs). Chaque emprunt concerne un seul livre et un seul étudiant : c’est la table Emprunt qui fait le lien.
- Un étudiant appartient à un seul cursus, mais un cursus peut avoir plusieurs étudiants (relation un-à-plusieurs).

---

## Contraintes à intégrer
- Les clés primaires et étrangères.
- Les types de relations (1:N, N:N).
- Les options ON DELETE (CASCADE ou SET NULL selon les cas).
- Les contraintes d’intégrité utiles (NOT NULL, UNIQUE, CHECK).
- Atomicité des attributs (pas de listes dans une cellule).

---

## Outil recommandé pour créer le schéma
Utilisez [dbdiagram.io](https://dbdiagram.io/home) — un outil gratuit et intuitif pour créer des schémas relationnels en ligne.

> Vous pouvez y décrire votre modèle avec sa syntaxe (DBML, proche du SQL) comme ceci :
```
Table livre {
  id int [pk]
  titre varchar
  annee_publication int
  auteur_id int [ref: > auteur.id]
}

Table auteur {
  id int [pk]
  ...
}
```

---

## Livrables attendus
- Un schéma relationnel clair avec les entités, attributs, clés et relations.
- Une capture ou export du schéma depuis dbdiagram.io.
- Une brève justification des choix de modélisation (relations, contraintes, etc.).
- Les tables créées dans PostgreSQL, dans une nouvelle base de données bibliotheque.

---

## Ouvrir psql
Le serveur PostgreSQL du cours tourne dans le conteneur Docker `codespace-postgres` (voir [postgresql/README.md](../postgresql/README.md) pour le démarrer). Pour ouvrir psql à l’intérieur :

```bash
docker exec -it codespace-postgres psql -U postgres
```

## Créer la base
Dans psql :

```sql
CREATE DATABASE bibliotheque;
```
-> Ici la base se nomme bibliotheque

## Se connecter à la base
Toujours dans psql (commande propre à psql, ce n’est pas du SQL) :

```
\c bibliotheque
```
ou directement depuis le terminal :

```bash
docker exec -it codespace-postgres psql -U postgres -d bibliotheque
```

## Créer les tables
Une fois connecté à la nouvelle base, écrire et exécuter le script de création. Une table doit exister avant qu’une autre puisse la référencer : on crée donc d’abord les tables « parentes » (auteur, cursus), puis celles qui contiennent des clés étrangères (livre, etudiant, emprunt).

Début du script :

```sql
-- Table Auteur (créée en premier : livre la référence)
CREATE TABLE auteur (
    id SERIAL PRIMARY KEY
    -- ... à compléter
);

-- Table Livre
CREATE TABLE livre (
    id SERIAL PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    annee_publication INT,
    auteur_id INT REFERENCES auteur(id)
        ON DELETE SET NULL
);
```
