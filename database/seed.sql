
INSERT INTO adherents (nom, prenom, email, telephone, date_inscription)
VALUES
('Amrani', 'Youssef', 'youssef@example.com', '0612345678', '2026-12-15'),
('Alaoui', 'Sara', 'sara@example.com', '0623456789', '2026-12-15'),
('Bennani', 'Omar', 'omar@example.com', '0634567890', '2026-11-13'),
('Idrissi', 'Salma', 'salma@example.com', '0645678901', '2026-12-15'),
('Tazi', 'Hamza', 'hamza@example.com', '0656789012', '2026-10-10'),
('Fassi', 'Nadia', 'nadia@example.com', '0667890123', '2026-09-05'),
('Chraibi', 'Mehdi', 'mehdi@example.com', '0678901234', '2026-08-20'),
('Mansouri', 'Imane', 'imane@example.com', '0689012345', '2026-07-15'),
('Benali', 'Karim', 'karim@example.com', '0690123456', '2026-06-01'),
('Rami', 'Lina', 'lina@example.com', '0601234567', '2026-05-12');


INSERT INTO ouvrages (titre, auteur, ISBN, annee_publication, nombre_exemplaires)
VALUES
('Clean Code', 'Robert Martin', 'ISBN001', 2008, 5),
('Atomic Habits', 'James Clear', 'ISBN002', 2018, 8),
('The Pragmatic Programmer', 'David Thomas', 'ISBN003', 1999, 3),
('Learning SQL', 'Alan Beaulieu', 'ISBN004', 2020, 6),
('JavaScript: The Good Parts', 'Douglas Crockford', 'ISBN005', 2008, 4),
('Eloquent JavaScript', 'Marijn Haverbeke', 'ISBN006', 2018, 7),
('Python Crash Course', 'Eric Matthes', 'ISBN007', 2019, 6),
('Deep Work', 'Cal Newport', 'ISBN008', 2016, 6),
('Design Patterns', 'Erich Gamma', 'ISBN009', 1994, 5),
('HTML and CSS', 'Jon Duckett', 'ISBN010', 2011, 7),
('Java: The Complete Reference', 'Herbert Schildt', 'ISBN011', 2021, 4),
('Introduction to Algorithms', 'Thomas Cormen', 'ISBN012', 2009, 5),
('Database System Concepts', 'Abraham Silberschatz', 'ISBN013', 2019, 6),
('Learning PHP', 'Robin Nixon', 'ISBN014', 2021, 3),
('The Clean Coder', 'Robert Martin', 'ISBN015', 2011, 4),
('You Dont Know JS', 'Kyle Simpson', 'ISBN016', 2015, 5),
('Artificial Intelligence', 'Stuart Russell', 'ISBN017', 2020, 4),
('Computer Networking', 'James Kurose', 'ISBN018', 2021, 6),
('Cybersecurity Essentials', 'Charles Brooks', 'ISBN019', 2018, 3),
('The Lean Startup', 'Eric Ries', 'ISBN020', 2011, 5);



INSERT INTO categories (libelle, description_book)
VALUES
('Programmation', 'Livres sur le développement logiciel'),
('Développement personnel', 'Livres sur les habitudes'),
('Informatique', 'Livres sur les technologies'),
('Base de données', 'Livres sur SQL'),
('Réseaux', 'Livres sur les réseaux informatiques'),
('Intelligence artificielle', 'Livres sur l IA'),
('Cybersécurité', 'Livres sur la sécurité informatique'),
('Entrepreneuriat', 'Livres sur les entreprises'),
('Web', 'Livres sur le développement web'),
('Algorithmique', 'Livres sur les algorithmes');



INSERT INTO prets (date_sortie, date_retour, date_retour_reelle, adherent_id, ouvrage_id)
VALUES
('2026-12-01', '2026-12-10', '2026-12-09', 1, 1),
('2026-12-02', '2026-12-12', NULL, 2, 2),
('2026-11-20', '2026-11-30', '2026-12-05', 3, 3),
('2026-12-05', '2026-12-15', '2026-12-14', 1, 2),
('2026-12-06', '2026-12-16', NULL, 4, 4),
('2026-11-01', '2026-11-10', '2026-11-09', 5, 5),
('2026-10-15', '2026-10-25', '2026-10-24', 6, 6),
('2026-10-20', '2026-10-30', NULL, 7, 7),
('2026-09-10', '2026-09-20', '2026-09-18', 8, 8),
('2026-09-15', '2026-09-25', '2026-09-26', 9, 9),
('2026-12-07', '2026-12-17', NULL, 10, 11),
('2026-12-08', '2026-12-18', NULL, 2, 12),
('2026-11-05', '2026-11-15', '2026-11-20', 3, 13),
('2026-10-01', '2026-10-10', '2026-10-08', 4, 14),
('2026-09-01', '2026-09-10', '2026-09-10', 5, 15);




INSERT INTO ouvrage_categories (ouvrage_id, categorie_id)
VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 4),
(5, 1),
(6, 9),
(7, 1),
(8, 2),
(9, 3),
(10, 9),
(11, 1),
(12, 10),
(13, 4),
(14, 9),
(15, 1),
(16, 1),
(17, 6),
(18, 5),
(19, 7),
(20, 8);
