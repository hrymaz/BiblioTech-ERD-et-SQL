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
)