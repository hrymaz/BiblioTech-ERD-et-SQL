INSERT INTO adherents (nom ,prenom ,email ,telephone ,date_inscription)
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

INSERT INTO ouvrages (titre ,auteur ,ISBN ,annee_publication ,nombre_exemplaires )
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
('HTML and CSS', 'Jon Duckett', 'ISBN010', 2011, 7);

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

