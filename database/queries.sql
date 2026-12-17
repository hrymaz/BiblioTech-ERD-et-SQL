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
FROM ouvrages
ORDER BY titre ASC
LIMIT 3;

-- 3. Rechercher un ouvrage par son titre. 

SELECT titre, auteur, ISBN, nombre_exemplaires
FROM ouvrages
WHERE titre = 'Clean Code';

-- 4. Afficher les 5 prêts les plus récents. 

SELECT date_sortie, date_retour, date_retour_reelle, adherent_id, ouvrage_id
FROM prets
ORDER BY date_sortie DESC
LIMIT 5 ; 

-- 5. Afficher les prêts en retard et non retournés.

SELECT id, date_retour, adherent_id, ouvrage_id
FROM prets
WHERE date_retour_reelle IS NULL
AND date_retour < CURDATE();

-- 6. Afficher les ouvrages avec leurs catégories.

SELECT o.titre, c.libelle
FROM ouvrages o
INNER JOIN ouvrage_categories oc
    ON o.id = oc.ouvrage_id INNER JOIN categories c ON oc.categorie_id = c.id;

-- 7. Afficher les ouvrages qui n'ont jamais été empruntés. 

SELECT o.id, o.titre, o.auteur
FROM ouvrages o
LEFT JOIN prets p
    ON o.id = p.ouvrage_id
WHERE p.id IS NULL;

-- 8. Afficher les adhérents ayant effectué plus d'un prêt.

SELECT adherent_id, COUNT(*) AS nombre_prets
FROM prets
GROUP BY adherent_id
HAVING COUNT(*) > 1;

-- 9. Afficher les ouvrages empruntés plus d'une fois.

SELECT
    o.titre,
    o.auteur,
    COUNT(p.id) AS nombre_emprunts
FROM ouvrages o
INNER JOIN prets p
    ON o.id = p.ouvrage_id
GROUP BY o.id, o.titre, o.auteur
HAVING COUNT(p.id) > 1;

-- 10. Afficher tous les adhérents avec leur nombre de prêts, même sans prêt.

SELECT
    a.id,
    a.nom,
    a.prenom,
    COUNT(p.id) AS nombre_prets
FROM adherents a
LEFT JOIN prets p
    ON a.id = p.adherent_id
GROUP BY a.id, a.nom, a.prenom;

