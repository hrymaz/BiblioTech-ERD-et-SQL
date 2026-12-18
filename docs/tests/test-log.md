# Manual Test Log — BiblioTech

## US-05 — Vérification de l'intégrité des données

**Base de données :** MySQL  
**Date des tests :** 18/12/2026

### 1. Vérification de l'unicité de l'email

- **Action :** Insérer un adhérent avec un email déjà existant.
- **Résultat attendu :** Refus de l'insertion.
- **Résultat obtenu :** Erreur `Duplicate entry` sur la contrainte UNIQUE de l'email.
- **Statut :** PASS

### 2. Vérification de l'unicité de l'ISBN

- **Action :** Insérer un ouvrage avec un ISBN déjà existant (`ISBN001`).
- **Résultat attendu :** Refus de l'insertion.
- **Résultat obtenu :** Erreur `Duplicate entry` sur la contrainte UNIQUE de l'ISBN.
- **Statut :** PASS

### 3. Test de suppression d'un adhérent

- **Action :** Supprimer un adhérent qui possède des prêts associés.
- **Résultat attendu :** Empêcher la suppression pour préserver l'intégrité référentielle.
- **Résultat obtenu :** Erreur MySQL `1451` (foreign key constraint).
- **Comportement choisi :** RESTRICT.
- **Statut :** PASS

### 4. Vérification des valeurs par défaut

- **Action :** Insérer un adhérent sans préciser son statut.
- **Résultat attendu :** Le statut prend automatiquement la valeur `actif`.
- **Résultat obtenu :** Valeur par défaut appliquée.
- **Statut :** PASS

### 5. Vérification de la contrainte CHECK

- **Action :** Insérer un ouvrage avec `nombre_exemplaires = -1`.
- **Résultat attendu :** Refus d'une quantité négative.
- **Résultat obtenu :** Erreur MySQL `3819` (CHECK constraint).
- **Statut :** PASS

### 6. Test d'une insertion invalide

- **Action :** Tenter une insertion qui ne respecte pas une contrainte de la base de données.
- **Résultat attendu :** Refus de l'insertion.
- **Résultat obtenu :** Insertion refusée par MySQL avec un message d'erreur.
- **Statut :** PASS

---

## Conclusion

Les tests manuels confirment le fonctionnement des contraintes d'intégrité :

- UNIQUE pour les emails et les ISBN.
- RESTRICT pour protéger les adhérents liés aux prêts.
- DEFAULT pour les valeurs automatiques.
- CHECK pour empêcher les quantités négatives.

**US-05 : Tests manuels effectués et documentés.**