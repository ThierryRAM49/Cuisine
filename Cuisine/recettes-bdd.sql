CREATE DATABASE IF NOT EXISTS cuisine_db;
USE cuisine_db;

-- Table catégories (One)
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

-- Table recettes (Many)
CREATE TABLE recettes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    description TEXT,
    id_categorie INT NOT NULL,
    FOREIGN KEY (id_categorie) REFERENCES categories(id)
);

-- Table ingrédients
CREATE TABLE ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

-- Table pivot Many-to-Many sans colonne supplémentaire
CREATE TABLE recette_ingredient (
    id_recette INT,
    id_ingredient INT,
    PRIMARY KEY (id_recette, id_ingredient),
    FOREIGN KEY (id_recette) REFERENCES recettes(id),
    FOREIGN KEY (id_ingredient) REFERENCES ingredients(id)
);

-- Insertion catégories
INSERT INTO categories (nom) VALUES
('Entrée'),
('Plat'),
('Dessert');

-- Insertion ingrédients
INSERT INTO ingredients (nom) VALUES
('Tomate'),
('Mozzarella'),
('Basilic'),
('Pâtes'),
('Huile d\'olive'),
('Sel'),
('Poivre'),
('Sucre'),
('Farine'),
('Beurre'),
('Œufs'),
('Lait');

-- Insertion recettes
INSERT INTO recettes (titre, description, id_categorie) VALUES
('Salade Caprese', 'Tomates fraîches, mozzarella et basilic.', 1),
('Pâtes à l\'huile d\'olive', 'Pâtes simples avec huile d\'olive, sel et poivre.', 2),
('Crêpes sucrées', 'Crêpes légères avec farine, œufs, lait, beurre et sucre.', 3);

-- Association ingrédients avec recettes (sans quantité)
INSERT INTO recette_ingredient (id_recette, id_ingredient) VALUES
-- Salade Caprese
(1, 1),
(1, 2),
(1, 3),
(1, 5),
(1, 6),
(1, 7),

-- Pâtes à l'huile d'olive
(2, 4),
(2, 5),
(2, 6),
(2, 7),

-- Crêpes sucrées
(3, 9),
(3, 10),
(3, 11),
(3, 12),
(3, 8);