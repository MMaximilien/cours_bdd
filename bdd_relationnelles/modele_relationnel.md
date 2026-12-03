
# Introduction
Ce document présente les notions essentielles des modèles relationnels : clés (primaire / étrangère), types de relations (plusieurs-à-un, un-à-plusieurs, un-à-un, plusieurs-à-plusieurs), contraintes d'intégrité et options ON DELETE pour les contraintes de clé étrangère.

---

# Clés primaire et clé étrangère
- Définitions : Une clé primaire (PK) identifie de façon unique chaque enregistrement d'une table. Une clé étrangère (FK) est une colonne qui référence la PK d'une autre table pour établir une relation entre enregistrements.
- Usage courant : Dans une table etudiant la colonne id est la PK ; groupe_id est une FK pointant vers groupe.id. Cette organisation facilite les opérations de jointure (JOIN) et garantit l'intégrité référentielle.

---
# Relations
## Relation Un à Un
- Concept : Chaque enregistrement d'une table correspond à au plus un enregistrement dans l'autre table. La relation repose sur une FK déclarée avec une contrainte d'unicité (`UNIQUE`) pour empêcher plusieurs références identiques.
- Variantes : Une relation peut être obligatoire dans un sens (par exemple passeport obligatoire pour un certain type d'utilisateur) ou optionnelle dans l'autre (une personne peut exister sans passeport).
- Implémentation : placer la FK sur l'une des deux tables et ajouter une contrainte UNIQUE ; éventuellement rendre la FK NOT NULL si la dépendance est obligatoire.

---

## De Plusieurs-à-Un et d'Un-à-Plusieurs (perspectives inverses)
- Explication : « Plusieurs-à-un » et « un-à-plusieurs » sont deux points de vue d'une même relation : d'un côté de la FK on voit plusieurs enregistrements référer à un enregistrement unique dans l'autre table ; vu du côté opposé, un enregistrement est lié à plusieurs enregistrements.
- Cas courant : chaque etudiant a un ecole_id (FK) ; plusieurs étudiants peuvent appartenir à la même école — c'est une relation many-to-one du point de vue etudiant et one-to-many du point de vue ecole.
- Anti-pattern : stocker une liste de PK dans une colonne (table avec colonne contenant plusieurs clés) est déconseillé en relationnel ; mieux vaut une table liée par FKs.

---

## Relation Plusieurs-à-Plusieurs
- Concept : Deux tables peuvent être reliées par plusieurs enregistrements de chaque côté. On introduit une table intermédiaire (table d'association) contenant au minimum deux colonnes `premiere_table_id` et `seconde_table_id`, qui sont des FK vers leurs tables respectives. Le couple de ces deux colonnes doit être unique : soit il sert de clé primaire (clé composite), soit on ajoute un `id` comme clé primaire et une contrainte `UNIQUE` sur le couple.
- Exemple : service d'autopartage avec table conducteur_voiture reliant conducteur.id et voiture.id ; plusieurs conducteurs peuvent avoir conduit plusieurs voitures et inversement.
- Remarque de diagramme : les tables d'association sont souvent omises dans les diagrammes simplifiés, mais sont nécessaires pour la modélisation physique et les requêtes efficaces.

---

# Contraintes d'intégrité
En plus des clés primaires et étrangères, le SGBD peut vérifier d'autres règles à chaque insertion ou modification. Une ligne qui ne les respecte pas est refusée.

| Contrainte | Rôle | Exemple |
|---|---|---|
| `PRIMARY KEY` | Identifiant unique et non nul de chaque ligne | `id SERIAL PRIMARY KEY` |
| `FOREIGN KEY` / `REFERENCES` | La valeur doit exister dans la table référencée | `groupe_id INT REFERENCES groupe(id)` |
| `NOT NULL` | La colonne doit toujours être renseignée | `nom TEXT NOT NULL` |
| `UNIQUE` | Deux lignes ne peuvent pas avoir la même valeur | `email TEXT UNIQUE` |
| `CHECK` | La valeur doit respecter une condition | `age INT CHECK (age >= 16)` |
| `DEFAULT` | Valeur utilisée si aucune n'est fournie (ce n'est pas une vérification, mais elle se déclare au même endroit) | `date_inscription DATE DEFAULT CURRENT_DATE` |

---

# Options ON DELETE pour les contraintes de clé étrangère
## - Rôle :
l'option ON DELETE définit le comportement lorsqu'un enregistrement référencé (la PK) est supprimé ; cette option doit être précisée à la création de la FK (par l'interface du SGBD ou explicitement en SQL).
## - Principales actions :
  - CASCADE : suppression en cascade des enregistrements dépendants (si le groupe est supprimé, supprimer tous les étudiants liés).
  - RESTRICT / NO ACTION : empêche la suppression tant qu'il existe des enregistrements dépendants (garantit l'intégrité). NO ACTION est le comportement par défaut si on ne précise rien.
  - SET NULL : remplace la FK par NULL dans les enregistrements dépendants ; la colonne FK doit accepter les valeurs NULL pour être utilisable.
  - SET DEFAULT : remplace la FK par une valeur par défaut définie au niveau de la colonne plutôt que par NULL.

---

## Exemples SQL pratiques
- Création d'une FK simple (many-to-one) :
```sql
CREATE TABLE groupe (
  id SERIAL PRIMARY KEY,
  nom TEXT NOT NULL,
  niveau TEXT
);

CREATE TABLE etudiant (
  id SERIAL PRIMARY KEY,
  nom TEXT NOT NULL,
  prenom TEXT,
  age INT CHECK (age >= 16),
  groupe_id INT REFERENCES groupe(id) ON DELETE SET NULL
);
```
- Relation un-à-un (une personne a au plus un passeport) :
```sql
CREATE TABLE personne (
  id SERIAL PRIMARY KEY,
  nom TEXT NOT NULL
);

CREATE TABLE passeport (
  id SERIAL PRIMARY KEY,
  numero TEXT NOT NULL UNIQUE,
  personne_id INT NOT NULL UNIQUE REFERENCES personne(id) ON DELETE CASCADE
);
```
-> Le `UNIQUE` sur `personne_id` empêche une personne d'avoir deux passeports.

- Table d'association pour many-to-many :
```sql
CREATE TABLE conducteur (
  id SERIAL PRIMARY KEY,
  nom TEXT NOT NULL
);

CREATE TABLE voiture (
  id SERIAL PRIMARY KEY,
  immatriculation TEXT NOT NULL UNIQUE
);

CREATE TABLE conducteur_voiture (
  conducteur_id INT REFERENCES conducteur(id) ON DELETE CASCADE,
  voiture_id INT REFERENCES voiture(id) ON DELETE CASCADE,
  PRIMARY KEY (conducteur_id, voiture_id)
);
```
-> La clé primaire composite `(conducteur_id, voiture_id)` empêche d'enregistrer deux fois le même couple conducteur / voiture.

Ces exemples illustrent l'utilisation des PK/FK, des contraintes et des options ON DELETE présentées précédemment. Les tables référencées (`groupe`, `personne`, `conducteur`, `voiture`) doivent être créées avant les tables qui les référencent.

---

# Bonnes pratiques et conseils de conception
- Définir clairement la dépendance entre entités pour choisir la bonne option ON DELETE (ex. CASCADE quand la vie de l'enfant dépend du parent, SET NULL ou RESTRICT sinon).
- Préférer une table d'association pour représenter les relations plusieurs-à-plusieurs plutôt que stocker des listes dans une colonne.
- Utiliser des contraintes d'unicité sur la FK quand la relation doit être strictement un-à-un.
- Déclarer les règles métier simples (NOT NULL, UNIQUE, CHECK) dans la base plutôt que de compter uniquement sur l'application pour les vérifier.
- Tester les effets des options ON DELETE dans un environnement de développement avant production pour éviter suppressions involontaires.

---

# Résumé rapide
- PK = identifiant unique d'une table ; FK = référence vers une PK d'une autre table ; relations se traduisent par FKs et tables d'association pour les many-to-many.
- Les relations plusieurs↔un sont la forme la plus courante ; un-à-un exige une contrainte UNIQUE sur la FK ; plusieurs-à-plusieurs nécessite une table intermédiaire.
- NOT NULL, UNIQUE et CHECK complètent les clés pour garantir la qualité des données.
- ON DELETE contrôle le comportement lors de la suppression du parent : CASCADE, RESTRICT/NO ACTION, SET NULL, SET DEFAULT.

---
