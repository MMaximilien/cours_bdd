DROP TABLE IF EXISTS emprunt;
DROP TABLE IF EXISTS etudiant;
DROP TABLE IF EXISTS cursus;
DROP TABLE IF EXISTS livre;
DROP TABLE IF EXISTS auteur;

CREATE TABLE "auteur" (
  "id" int PRIMARY KEY NOT NULL,
  "nom" varchar NOT NULL,
  "prenom" varchar NOT NULL,
  "date_naissance" date
);

CREATE TABLE "livre" (
  "id" int PRIMARY KEY NOT NULL,
  "titre" varchar NOT NULL,
  "genre" varchar,
  "annee_publication" int,
  "auteur_id" int NOT NULL
);

CREATE TABLE "cursus" (
  "id" int PRIMARY KEY NOT NULL,
  "nom" varchar NOT NULL,
  "annee" int NOT NULL,
  "type" varchar NOT NULL
);

CREATE TABLE "etudiant" (
  "id" int PRIMARY KEY NOT NULL,
  "nom" varchar NOT NULL,
  "prenom" varchar NOT NULL,
  "date_naissance" date,
  "cursus_id" int NOT NULL
);

CREATE TABLE "emprunt" (
  "id" int PRIMARY KEY NOT NULL,
  "livre_id" int NOT NULL,
  "etudiant_id" int NOT NULL,
  "date_emprunt" datetime NOT NULL,
  "motif" varchar
);

ALTER TABLE "livre" ADD FOREIGN KEY ("auteur_id") REFERENCES "auteur" ("id") DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "etudiant" ADD FOREIGN KEY ("cursus_id") REFERENCES "cursus" ("id") DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "emprunt" ADD FOREIGN KEY ("livre_id") REFERENCES "livre" ("id") DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "emprunt" ADD FOREIGN KEY ("etudiant_id") REFERENCES "etudiant" ("id") DEFERRABLE INITIALLY IMMEDIATE;
