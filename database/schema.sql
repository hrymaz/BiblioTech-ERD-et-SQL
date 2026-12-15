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