-- =============================================
-- lab3_queries.sql
-- Exercices MySQL : Sélection, filtrage, tri
-- =============================================

-- Étape 2 – Sélection de toutes les colonnes
SELECT * FROM auteur;

-- Étape 3 – Sélection de colonnes spécifiques
SELECT id, nom FROM abonne;

-- Étape 4 – Filtrage simple avec WHERE
SELECT titre, disponible
FROM ouvrage
WHERE disponible = TRUE;

-- Étape 5 – Opérateurs de comparaison
SELECT *
FROM emprunt
WHERE date_debut > '2025-06-01';

-- Étape 6 – Opérateurs logiques
-- Combiner conditions avec AND
SELECT titre
FROM ouvrage
WHERE disponible = FALSE
  AND auteur_id = 3;

-- Combiner conditions avec OR
SELECT nom
FROM abonne
WHERE email LIKE '%@gmail.com'
   OR email LIKE '%@yahoo.fr';

-- Négation avec NOT
SELECT *
FROM abonne
WHERE NOT (email LIKE '%@example.com');

-- Étape 7 – Recherche par motif avec LIKE
-- Commence par M
SELECT nom
FROM auteur
WHERE nom LIKE 'M%';

-- Contient @
SELECT email
FROM abonne
WHERE email LIKE '%@%';

-- Étape 8 – Ensembles et intervalles
-- IN : abonnés avec ID 1,3,5
SELECT nom
FROM abonne
WHERE id IN (1, 3, 5);

-- BETWEEN : emprunts entre deux dates
SELECT *
FROM emprunt
WHERE date_debut BETWEEN '2025-05-01' AND '2025-05-31';

-- Étape 9 – Gestion des valeurs NULL
-- Emprunts toujours en cours
SELECT *
FROM emprunt
WHERE date_fin IS NULL;

-- Emprunts terminés
SELECT *
FROM emprunt
WHERE date_fin IS NOT NULL;

-- Étape 10 – Tri et pagination
-- Trier ouvrages par titre croissant
SELECT titre, disponible
FROM ouvrage
ORDER BY titre ASC;

-- Limiter nombre de résultats
SELECT *
FROM abonne
ORDER BY id
LIMIT 10;

-- Pagination : page 2, 5 lignes par page
SELECT *
FROM abonne
ORDER BY id
LIMIT 5 OFFSET 5;

-- Étape 11 – Exercices pratiques

-- 1. Trois ouvrages les plus récemment ajoutés
SELECT id, titre, disponible
FROM ouvrage
ORDER BY id DESC
LIMIT 3;

-- 2. Auteurs dont le nom contient au moins cinq caractères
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
