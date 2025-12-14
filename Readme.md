# Lab 3 – Requêtes SQL MySQL

## Description
Ce laboratoire pratique les commandes SQL `SELECT` sur la base de données d'une bibliothèque scolaire.  
Objectifs :
- Sélection de colonnes et de lignes
- Filtrage simple et complexe (`WHERE`, `AND`, `OR`, `NOT`)
- Recherche par motif (`LIKE`)
- Gestion des ensembles (`IN`) et intervalles (`BETWEEN`)
- Gestion des valeurs `NULL`
- Tri et pagination
- Exercices pratiques combinant filtrage et tri

Tables principales : `auteur`, `ouvrage`, `abonne`, `emprunt`

## Commandes SQL complètes

```sql
-- Connexion à la base
USE bibliotheque;

-- Sélection de toutes les colonnes
SELECT * FROM auteur;

-- Sélection de colonnes spécifiques
SELECT id, nom FROM abonne;

-- Filtrage simple
SELECT titre, disponible
FROM ouvrage
WHERE disponible = TRUE;

-- Opérateurs de comparaison
SELECT *
FROM emprunt
WHERE date_debut > '2025-06-01';

-- Opérateurs logiques
SELECT titre
FROM ouvrage
WHERE disponible = FALSE AND auteur_id = 3;

SELECT nom
FROM abonne
WHERE email LIKE '%@gmail.com' OR email LIKE '%@yahoo.fr';

SELECT *
FROM abonne
WHERE NOT (email LIKE '%@example.com');

-- Recherche par motif (LIKE)
SELECT nom FROM auteur WHERE nom LIKE 'M%';
SELECT email FROM abonne WHERE email LIKE '%@%';

-- Ensembles et intervalles
SELECT nom FROM abonne WHERE id IN (1, 3, 5);
SELECT * FROM emprunt WHERE date_debut BETWEEN '2025-05-01' AND '2025-05-31';

-- Gestion des valeurs NULL
SELECT * FROM emprunt WHERE date_fin IS NULL;
SELECT * FROM emprunt WHERE date_fin IS NOT NULL;

-- Tri et pagination
SELECT titre, disponible FROM ouvrage ORDER BY titre ASC;
SELECT * FROM abonne ORDER BY id LIMIT 10;
SELECT * FROM abonne ORDER BY id LIMIT 5 OFFSET 5;

-- Exercices pratiques

-- 1. Trois ouvrages les plus récents
SELECT id, titre, disponible
FROM ouvrage
ORDER BY id DESC
LIMIT 3;

-- 2. Auteurs dont le nom contient au moins 5 caractères
SELECT id, nom
FROM auteur
WHERE CHAR_LENGTH(nom) >= 5;

-- 3. Abonnés dont l'email ne provient pas de example.com
SELECT id, nom, email
FROM abonne
WHERE email NOT LIKE '%@example.com';

-- 4. Emprunts ayant duré plus de 30 jours
SELECT ouvrage_id, abonne_id, date_debut, date_fin,
       DATEDIFF(date_fin, date_debut) AS duree_jours
FROM emprunt
WHERE date_fin IS NOT NULL
  AND DATEDIFF(date_fin, date_debut) > 30;

-- 5. Abonnés Gmail par ordre alphabétique
SELECT id, nom, email
FROM abonne
WHERE email LIKE '%@gmail.com'
ORDER BY nom ASC;
```
## Livrables

* Script SQL : lab3_queries.sql contenant toutes les commandes ci-dessus.

* Fichier exporté : resultats.txt généré depuis MySQL CLI contient les resultats .