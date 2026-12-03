# Modèles de Bases de Données

### Définitions clés

- Base de données (BD) : ensemble organisé d’informations stockées et accessibles.
- Système de gestion de base de données (SGBD / DBMS) : logiciel qui crée, lit, met à jour et supprime les données, et fournit des mécanismes d’accès, de sécurité et d’administration.

### Le SGBD fournit :
- Une interface pour les utilisateurs.
- Des outils pour organiser et superviser les données.

---

## Principaux types de modèles

- Relationnel
  - Données organisées en tables (lignes/colonnes)
  - Relations exprimées par clés et jointures
  - Utilise le langage SQL pour interroger et manipuler les données
  - Convient aux schémas structurés, à l’intégrité référentielle et aux requêtes SQL
  - Exemples de SGBD : PostgreSQL, MySQL, Oracle Database

- NoSQL (non relationnel)
  Regroupe plusieurs modèles optimisés pour la flexibilité et la scalabilité horizontale :
  - Document : enregistrements stockés sous forme de documents (souvent JSON) ; schéma flexible (ex : MongoDB)
  - Clé‑valeur : paires clé → valeur simples ; accès très rapide (ex : Redis)
  - Colonnes larges : familles de colonnes, lignes dynamiques ; adapté au big data (ex : Cassandra)
  - Graphe : nœuds et arêtes avec propriétés ; optimisé pour parcours relationnels (ex : Neo4j)

- Multi‑modèle
  - Combine plusieurs types de structures (relationnel + NoSQL).

---

## Exemple conceptuel étudiant

- Relationnel : table etudiant (id, nom, prenom, age) ; relations via clés étrangères
- Document : collection etudiants ; chaque document JSON contient id, nom, prenom, age et champs imbriqués (adresses, groupes)
- Clé‑valeur : clé etudiant:123 → valeur = sérialisation de l’étudiant
- Colonnes larges : ligne identifiée par id avec colonnes dynamiques pour attributs et historiques
- Graphe : nœud Etudiant lié à des nœuds Cours, Groupe par des arêtes

---

## Comparatif par type avec exemples

| Type | Structure | Cas d’usage typiques | Exemples |
|---|---|---|---|
| Relationnel | Tables relationnelles; schéma fixe | Transactions ACID*, reporting, ERP** | PostgreSQL; MySQL; Oracle Database; SQL Server |
| Document | Documents JSON/BSON dans des collections | API backends, données semi-structurées | MongoDB; CouchDB; Couchbase |
| Clé‑valeur | Paires clé → valeur | Caches, sessions, configuration | Redis; Amazon DynamoDB |
| Colonnes larges | Familles de colonnes; lignes dynamiques | Ingestion massive, séries temporelles | Apache Cassandra; HBase |
| Graphe | Nœuds et arêtes avec propriétés | Réseaux sociaux, recommandations | Neo4j; JanusGraph |

> Remarque : certains SGBD sont multi‑modèles et combinent paradigmes (ex. ArangoDB, Couchbase, Oracle).  
*:Atomicité, Cohérence, Isolation, Durabilité  
**:Enterprise Resource Planning

---

## Les 4 propriétés ACID
### 1. Atomicité (All-or-Nothing)
Principe : Une transaction est indivisible. Soit toutes les opérations réussissent, soit aucune n’est appliquée.

Exemple : Transfert de 100 € du compte A vers le compte B.
Débit de A (-100 €)
Crédit de B (+100 €)  

Si le débit réussit mais que le crédit échoue, la transaction est annulée et A retrouve son solde initial.

### 2. Cohérence (Consistency)
Principe : Une transaction doit amener la base d’un état valide à un autre, en respectant toutes les règles et contraintes.

Exemple : Dans une banque, la somme totale des soldes doit rester constante.
Avant transfert : A = 500 €, B = 200 € → Total = 700 €
Après transfert : A = 400 €, B = 300 € → Total = 700 €
La règle métier est respectée, la base reste cohérente.

### 3. Isolation (Isolation)
Principe : Les transactions concurrentes ne doivent pas interférer entre elles. Le résultat doit être le même que si elles étaient exécutées séquentiellement.

Exemple :
Transaction T1 : transfert de 50 € de X vers Y.
Transaction T2 : lecture des soldes de X et Y.  
T2 ne doit pas voir les modifications de T1 tant qu’elle n’est pas validée (évite les dirty reads, non-repeatable reads, phantom reads).

### 4. Durabilité (Durability)
Principe : Une fois validée (commit), une transaction est permanente, même en cas de panne système.

Exemple : Après un virement validé, si le serveur tombe en panne, les nouvelles valeurs des comptes sont sauvegardées sur disque et restaurées au redémarrage

---

## Base document

### Principe
Chaque enregistrement est un document autonome (souvent JSON) rangé dans une collection. Les documents d’une même collection n’ont pas besoin d’avoir exactement les mêmes champs, et les données liées peuvent être imbriquées dans le document au lieu d’être réparties dans plusieurs tables.

### Exemple JSON
```json
{
  "id": "etudiant-123",
  "nom": "Diop",
  "prenom": "Aïcha",
  "age": 24,
  "email": "aicha.diop@example.com",
  "adresses": [
    {
      "type": "domicile",
      "rue": "12 rue des Fleurs",
      "ville": "Paris",
      "code_postal": "75001"
    }
  ],
  "groupes": [
    {
      "groupe_id": "BG1",
      "role": "membre"
    }
  ],
  "inscriptions": [
    {
      "cours_id": "CS101",
      "annee": 2025,
      "note": "A"
    }
  ],
  "metadata": {
    "created_at": "2025-11-01T09:30:00Z",
    "last_updated": "2025-11-09T15:47:00Z"
  }
}
```

Le même étudiant dans une base relationnelle :

| id | nom | prenom | age | email |
|---:|---|---|---:|---|
| 123 | Diop | Aïcha | 24 | aicha.diop@example.com |

- Dans un schéma relationnel complet, des tables séparées contiendraient adresses, groupes et inscriptions liées par des clés étrangères (etudiant_id) au lieu d’être imbriquées dans le même enregistrement.

### Intérêt
Schéma flexible : on peut ajouter un champ sans modifier toute la base.
Lecture d’un objet complet en une seule opération, sans jointure.
Correspondance naturelle avec les objets manipulés dans le code (API, applications web).

### Inconvénients
Duplication possible des données (une même information recopiée dans plusieurs documents).
Requêtes croisant plusieurs collections plus difficiles qu’en SQL.

---

## Base orientée colonne
### Principe
Contrairement aux bases relationnelles classiques (orientées lignes), une base orientée colonne enregistre toutes les valeurs d’une même colonne ensemble sur le disque :

Base orientée ligne : chaque ligne est stockée comme un enregistrement complet.
Base orientée colonne : chaque colonne est stockée séparément, regroupant toutes les valeurs d’un même champ.

Exemple simplifié :
|ID|Nom|Âge|
|--|---|---|
|1	|Alice	|30|
|2	|Bob	|25|
|3	|Charlie	|35|

Stockage ligne : `[1, Alice, 30], [2, Bob, 25], [3, Charlie, 35]`  
Stockage colonne : `[1, 2, 3], [Alice, Bob, Charlie], [30, 25, 35]`

Exemples : ClickHouse, Amazon Redshift, Google BigQuery, DuckDB.

> Attention à ne pas confondre avec les bases à **colonnes larges** (Cassandra, HBase) vues dans le comparatif : malgré leur nom, celles-ci stockent les données ligne par ligne, avec un nombre de colonnes variable d’une ligne à l’autre. Le stockage en colonnes décrit ici est un choix de stockage physique, utilisé surtout pour l’analyse de données.

### Intérêt
Performance analytique : lecture rapide des colonnes pertinentes sans charger les autres.
Compression efficace : les données similaires dans une colonne se compressent mieux.
Scalabilité : adapté aux architectures distribuées et aux entrepôts de données massifs.

### Inconvénients
Moins efficace pour les écritures fréquentes : insérer une ligne complète nécessite de modifier plusieurs blocs de colonnes

---

## Base clé-valeur

### Principe fondamental
Chaque élément est identifié par une clé unique, et associé à une valeur arbitraire (texte, nombre, JSON, binaire…).

Exemple :
```json
{
  "user_123": "Alice",
  "user_456": "Bob",
  "user_789": "Charlie"
}
```
-> Ici, user_123 est la clé, "Alice" est la valeur.

### Intérêt
Ultra rapide pour les lectures et écritures simples
Scalabilité horizontale : facile à répartir sur plusieurs serveurs
Structure flexible : pas besoin de schéma prédéfini

### Inconvénients
Pas de requêtes complexes (pas de jointures, filtres avancés)
Moins adapté aux données relationnelles ou fortement structurées

---

## Base de graphes

### Principe
Les données sont des **nœuds** (les objets : un étudiant, un cours) reliés par des **arêtes** (les liens : « suit », « est ami avec »). Nœuds et arêtes peuvent porter des propriétés.

Exemple :
```
(Aïcha:Etudiant) -[:SUIT {annee: 2025}]-> (CS101:Cours)
(Aïcha:Etudiant) -[:AMI_AVEC]-> (Bob:Etudiant)
```

### Intérêt
Parcours de liens très rapide, même sur plusieurs niveaux (« les amis de mes amis »), là où le SQL enchaînerait les jointures.
Modèle proche de la réalité pour les réseaux (sociaux, routiers, recommandations, détection de fraude).

### Inconvénients
Peu adapté aux calculs sur de grands volumes (totaux, moyennes sur toute la base).
Langages de requête spécifiques (Cypher pour Neo4j) moins répandus que SQL.

---

## À retenir

- Aucun modèle n’est universel : le choix dépend des besoins métier, de la cohérence requise et de la scalabilité souhaitée.
- Relationnel = données bien structurées, contraintes fortes et requêtes SQL complexes.
- NoSQL = flexibilité et optimisation selon le modèle choisi, adapté aux données volumineuses ou peu structurées.

---


# Modèle Entité‑Relation — Présentation synthétique

Le modèle Entité‑Relation (ER) est la représentation graphique la plus courante pour concevoir la structure d’une base de données relationnelle ; il sert à schématiser entités, attributs et relations afin d’obtenir une structure cohérente avant implémentation.

---

## Concepts essentiels

- Entités : objets concrets ou abstraits (ex. Ecole, Etudiant). Représentées par un rectangle.
- Attributs : propriétés des entités (ex. id, nom, ville, prenom). Représentés par une ellipse.
- Relations : liens entre entités (ex. etudie entre Etudiant et Ecole). Représentées par un losange.

> Cette représentation (rectangle, ellipse, losange) s’appelle la **notation de Chen**. Elle est surtout utilisée pour la modélisation conceptuelle. Les outils de conception de schémas utilisent plutôt la **notation « patte de corbeau »** (*crow’s foot*), présentée plus bas.

---

## Exemple didactique (Ecole — Etudiant)

### Schéma ER simple :
```
   [Ecole]─────(etudie)─────[Etudiant]
   | id                     | id
   | nom                    | nom
   | ville                  | prenom
```
Ce que cela signifie : l’entité Ecole a des attributs id, nom, ville ; l’entité Etudiant a id, nom, prenom ; la relation etudie relie Etudiant à Ecole.

Relation implémentée en base relationnelle (clé étrangère) :
```
Table: ecole
+----+-----+-------+
| id | nom | ville |
+----+-----+-------+

Table: etudiant
+----+-----+--------+----------+
| id | nom | prenom | ecole_id |
+----+-----+--------+----------+
```
La colonne ecole_id dans etudiant est la clé étrangère qui capture la relation etudie entre Etudiant et Ecole.

---

## Représentations graphiques courantes

### Représentation tabulaire (format compact souvent utilisé) :
   Chaque entité devient un petit tableau à colonne unique — l’en‑tête est le nom de l’entité et chaque ligne liste un attribut.

   Exemple :
   ```
   ┌─────────┐        ┌────────────┐
   │ Ecole   │        │  Etudiant  │
   │ id      │        │ id         │
   │ nom     │        │ nom        │
   │ ville   │        │ prenom     │
   └─────────┘        │ ecole_id   │
                      └────────────┘
   ```

### Notation « patte de corbeau » (cardinalités)
   Les extrémités des liens indiquent combien d’enregistrements peuvent être reliés de chaque côté : un trait simple `|` signifie « un », la patte de corbeau `<` signifie « plusieurs ».

<img src="images/types_relations.png" alt="Notation patte de corbeau : to-One, to-Many, One-to-One, One-to-Many, Many-to-One, Many-to-Many" width="400" style="max-width:100%;height:auto;">

   (One = un, Many = plusieurs.)

---

## Règles pratiques lors de la modélisation

- Identifier d’abord les entités principales et leurs attributs obligatoires.
- Définir les relations et leur cardinalité (1‑1, 1‑n, n‑n) puis décider d’implémentation (clé étrangère ou table d’association).
- Pour éviter l’encombrement visuel, utiliser la représentation tabulaire quand une entité a beaucoup d’attributs.

---

## Checklist rapide pour convertir ER → schéma relationnel

1. Pour chaque entité, créer une table avec une clé primaire.
2. Pour chaque relation 1→n, ajouter une clé étrangère dans la table côté n.
3. Pour chaque relation n↔n, créer une table d’association avec les deux clés étrangères.
4. Vérifier la normalisation et retirer les redondances.
