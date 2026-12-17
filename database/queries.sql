-- Vérification des tables
SELECT * FROM adherents;
SELECT * FROM ouvrages;
SELECT * FROM categories;
SELECT * FROM prets;
-- 1. Afficher les 5 premiers adhérents actifs par ordre alphabétique. 

SELECT nom , prenom , email,  telephone
FROM adherents 
WHERE statut = 'actif'
ORDER BY nom ASC 
LIMIT 10 ; 

-- 2. Afficher les 3 premiers ouvrages par ordre alphabétique.

SELECT titre, auteur, ISBN, nombre_exemplaires 
FROM categories
ORDER BY titre ASC 
LIMIT 3 ; 

-- 3. Rechercher un ouvrage par son titre. 

SELECT titre, auteur, ISBN, nombre_exemplaires
FROM ouvrages
WHERE titre = 'Clean Code';

-- 4. Afficher les 5 prêts les plus récents. 

SELECT date_sortie, date_retour, date_retour_reelle, adherent_id, ouvrage_id
FROM prets
ORDER BY date_sortie DESC
LIMIT 5 ; 

