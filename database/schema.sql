CREATE DATABASE IF NOT EXISTS bibliotech ; 

USE bibliotech ; 

CREATE TABLE  IF NOT EXISTS adherents (
   id INT AUTO_INCREMENT PRIMARY KEY ,
   nom VARCHAR(100) NOT NULL ,
   prenom VARCHAR(100) NOT NULL ,
   email VARCHAR(150) NOT NULL UNIQUE ; 
   telephone VARCHAR(20) NOT NULL, 
   date_inscription DATA NOT NULL DEFAULT (CURRENT_DATE),
   statut ENUM('actif', 'suspendu') DEFAULT 'actif'
); 

CREATE TABLE IF NOT EXISTS ouvrages (
    id INT AUTO_INCREMENT PRIMARY KEY , 
    titre VARCHAR(100) NOT NULL ,
    auteur VARCHAR(100) NOT NULL , 
    ISBN VARCHAR(100) NOT NULL , 
    annee_publication INT ,
    nombre_exemplaires INT DEFAULT 0 
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT NOT NULL , 
    libelle VARCHAR(100) NOT NULL ,
    description_book TEXT 
); 

CREATE TABLE IF NOT EXISTS prets( 
    id INT AUTO_INCREMENT PRIMARY KEY ,
    date_sortie DATE NOT NULL ,
    date_retour DATE NOT NULL ,
    date_retour_réelle DATE  ,
    adherent_id INT ,
    ouvrage_id INT,

    FOREIGN KEY (adherent_id) REFERENCES adherents(id),
    FOREIGN KEY (ouvrage_id) REFERENCES ouvrages(id) 
);

CREATE TABLE IF NOT EXISTS ouvrage_categories (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    ouvrage_id INT NOT NULL ,
    categorie_id INT NOT NULL,

    FOREIGN KEY (ouvrage_id) REFERENCES ouvrages(id),
    FOREIGN KEY (categorie_id) REFERENCES categories(id),
    
    UNIQUE (ouvrage_id , categorie_id )
);