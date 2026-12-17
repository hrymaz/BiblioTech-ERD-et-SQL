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
