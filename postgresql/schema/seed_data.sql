-- Insertion de clients
INSERT INTO clients (nom, email, date_inscription) VALUES
('Alice Dupont', 'alice.dupont@example.com', '2022-01-10'),
('Bob Martin', NULL, '2025-02-05'),
('Claire Leroy', 'claire.leroy@yahoo.com', '2025-03-12'),
('David Moreau', NULL, '2021-04-20'),
('Emma Caron', 'emma.caron@example.com', '2025-05-15'),
('François Petit', 'francois.petit@gmail.com', '2024-02-01'),
('Julie Bernard', 'julie.bernard@example.com', '2025-07-18'),
('Karim Haddad', 'karim.haddad@example.com', '2025-08-09'),
('Laura Fontaine', 'laura.fontaine@gmail.com', '2025-09-25'),
('Nicolas Girard', 'nicolas.girard@example.com', '2025-10-30'),
('Marc Lefèvre', 'marc.lefevre@gmail.com', '2023-06-14');  -- client inscrit qui n'a jamais commandé


-- Insertion de produits
INSERT INTO produits (nom, famille, categorie, prix, stock) VALUES
('Macbook pro 2025', 'Ordinateur portable', 'Informatique', 1899.99, 10),
('Samsung Galaxy S25', 'Smartphone', 'Téléphonie', 999.99, 25),
('Bose QuietComfort', 'Casque audio', 'Son', 179.99, 50),
('Roccat Vulkan 120', 'Clavier', 'Informatique', 129.99, 15),
('Dell XPS 15', 'Ordinateur portable', 'Informatique', 1599.99, 12),
('iPhone 16 Pro', 'Smartphone', 'Téléphonie', 1299.99, 30),
('Sony WH-1000XM6', 'Casque audio', 'Son', 349.99, 40),
('Logitech MX Keys', 'Clavier', 'Informatique', 119.99, 20),
('Canon EOS R8', 'Appareil photo', 'Image', 1899.99, 8),
('Samsung Odyssey G9', 'Écran', 'Informatique', 1499.99, 5),
('Kindle Paperwhite', 'Tablette', 'Lecture', 149.99, 25),
('Google Pixel Watch 2', 'Montre connectée', 'Wearables', 399.99, 18),
('Nintendo Switch 2', 'Console', 'Gaming', 399.99, 50),
('Yamaha HS7', 'Enceinte', 'Son', 299.99, 12),
('Câble USB-C Anker', 'Câble', 'Accessoires', 19.99, 3),              -- petit prix, stock critique
('Logitech MX Master 3S', 'Souris', 'Accessoires', 99.99, 30);        -- jamais commandé


-- Insertion de commandes avec dates
INSERT INTO commandes (client_id, date_commande, statut) VALUES
(1, '2025-11-01 10:15:00', 'expédiée'),   -- commande 1  : Alice
(2, '2025-11-01 14:30:00', 'en cours'),   -- commande 2  : Bob
(1, '2025-11-03 09:45:00', 'en cours'),   -- commande 3  : Alice
(4, '2025-11-04 16:20:00', 'expédiée'),   -- commande 4  : David
(5, '2025-11-05 11:10:00', 'en cours'),   -- commande 5  : Emma
(6, '2025-11-06 13:55:00', 'expédiée'),   -- commande 6  : François
(7, '2025-11-07 15:40:00', 'en cours'),   -- commande 7  : Julie
(8, '2025-11-08 17:25:00', 'expédiée'),   -- commande 8  : Karim
(9, '2025-11-08 12:05:00', 'en cours'),   -- commande 9  : Laura
(10, '2025-11-10 18:45:00', 'expédiée'),  -- commande 10 : Nicolas
(2, '2025-11-11 09:30:00', 'expédiée'),   -- commande 11 : Bob
(3, '2025-11-12 14:15:00', 'en cours'),   -- commande 12 : Claire
(1, '2025-11-14 10:50:00', 'expédiée'),   -- commande 13 : Alice
(5, '2025-11-14 16:00:00', 'en cours'),   -- commande 14 : Emma
(6, '2025-11-15 11:35:00', 'expédiée'),   -- commande 15 : François
(7, '2025-11-15 13:20:00', 'en cours'),   -- commande 16 : Julie
(8, '2025-11-15 15:05:00', 'expédiée'),   -- commande 17 : Karim
(9, '2025-11-18 17:50:00', 'en cours'),   -- commande 18 : Laura
(10, '2025-11-19 12:25:00', 'expédiée'),  -- commande 19 : Nicolas
(4, '2025-11-20 14:10:00', 'en cours'),   -- commande 20 : David
(2, '2025-11-22 09:55:00', 'expédiée'),   -- commande 21 : Bob
(5, '2025-11-22 11:40:00', 'en cours'),   -- commande 22 : Emma
(6, '2025-11-22 13:25:00', 'expédiée'),   -- commande 23 : François
(7, '2025-11-24 15:10:00', 'en cours'),   -- commande 24 : Julie
(8, '2025-11-24 17:55:00', 'expédiée'),   -- commande 25 : Karim
(9, '2025-11-26 12:30:00', 'en cours'),   -- commande 26 : Laura
(10, '2025-11-28 18:15:00', 'expédiée'),  -- commande 27 : Nicolas
(4, '2025-11-28 10:00:00', 'en cours'),   -- commande 28 : David
(2, '2025-11-29 14:45:00', 'expédiée'),   -- commande 29 : Bob
(1, '2025-11-29 09:20:00', 'expédiée'),   -- commande 30 : Alice
(1, '2024-03-15 10:30:00', 'livrée'),     -- commande 31 : Alice (2024)
(6, '2024-06-10 16:45:00', 'livrée'),     -- commande 32 : François (2024)
(4, '2024-12-15 09:10:00', 'annulée');    -- commande 33 : David (2024)


-- Insertion de lignes de commande
INSERT INTO lignes_commandes (commande_id, produit_id, quantite, prix_unitaire) VALUES
(1, 1, 1, 1899.99),   -- Alice : Macbook Pro
(1, 3, 2, 179.99),    -- Alice : 2 casques Bose QuietComfort
(2, 2, 1, 999.99),    -- Bob : Galaxy S25
(3, 4, 1, 129.99),    -- Alice : Clavier Roccat
(4, 5, 1, 1599.99),   -- David : Dell XPS
(4, 4, 1, 129.99),    -- David : Clavier Roccat
(5, 6, 1, 1299.99),   -- Emma : iPhone 16 Pro
(6, 7, 2, 349.99),    -- François : 2 casques Sony
(7, 8, 1, 119.99),    -- Julie : Logitech MX Keys
(8, 9, 1, 1899.99),   -- Karim : Canon EOS R8
(9, 10, 1, 1499.99),  -- Laura : Samsung Odyssey G9
(10, 11, 1, 149.99),  -- Nicolas : Kindle Paperwhite
(11, 12, 1, 399.99),  -- Bob : Pixel Watch 2
(12, 13, 1, 399.99),  -- Claire : Nintendo Switch 2
(13, 14, 2, 299.99),  -- Alice : 2 enceintes Yamaha
(14, 3, 1, 179.99),   -- Emma : Bose QuietComfort
(15, 2, 2, 999.99),   -- François : 2 Galaxy S25
(16, 6, 1, 1299.99),  -- Julie : iPhone 16 Pro
(17, 1, 1, 1899.99),  -- Karim : Macbook Pro
(18, 5, 1, 1599.99),  -- Laura : Dell XPS
(19, 7, 1, 349.99),   -- Nicolas : Sony WH-1000XM6
(20, 8, 1, 119.99),   -- David : Logitech MX Keys
(20, 9, 1, 1899.99),  -- David : Canon EOS R8
(21, 9, 1, 1899.99),  -- Bob : Canon EOS R8
(22, 10, 1, 1499.99), -- Emma : Samsung Odyssey G9
(23, 11, 2, 149.99),  -- François : 2 Kindle
(24, 12, 1, 399.99),  -- Julie : Pixel Watch 2
(25, 13, 1, 399.99),  -- Karim : Nintendo Switch 2
(26, 14, 1, 299.99),  -- Laura : Yamaha HS7
(27, 3, 1, 179.99),   -- Nicolas : Bose QuietComfort
(28, 4, 1, 129.99),   -- David : Clavier Roccat
(29, 2, 1, 999.99),   -- Bob : Galaxy S25
(30, 6, 1, 1299.99),  -- Alice : iPhone 16 Pro
(30, 1, 1, 1899.99),  -- Alice : Macbook Pro
(31, 15, 2, 24.99),   -- Alice : 2 câbles USB-C (2024, le câble coûtait alors 24.99)
(32, 11, 1, 149.99),  -- François : Kindle Paperwhite (2024)
(32, 15, 1, 24.99),   -- François : câble USB-C (2024, prix de l'époque)
(33, 13, 1, 399.99);  -- David : Nintendo Switch 2 (2024, annulée)
