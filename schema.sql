-- Supprimer la base si elle existe pour permettre la réexécution du script
DROP DATABASE IF EXISTS mediatheque;

-- Créer et sélectionner la base de données
CREATE DATABASE mediatheque;
USE mediatheque;


-- Création de la table adherents
CREATE TABLE adherents (
    -- Identifiant unique généré automatiquement
    id_adherent INT PRIMARY KEY AUTO_INCREMENT,

    -- Informations obligatoires de l'adhérent
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,

    -- Email obligatoire et unique pour éviter les doublons
    email VARCHAR(255) NOT NULL UNIQUE,

    telephone VARCHAR(20),
    date_inscription DATE NOT NULL,

    -- Statut actif par défaut
    statut ENUM('actif', 'suspendu') NOT NULL DEFAULT 'actif'
);


-- Création de la table ouvrages
CREATE TABLE ouvrages (
    -- Identifiant unique de l'ouvrage
    id_ouvrage INT PRIMARY KEY AUTO_INCREMENT,

    titre VARCHAR(100) NOT NULL,
    auteur VARCHAR(100) NOT NULL,

    -- ISBN obligatoire et unique
    ISBN VARCHAR(13) NOT NULL UNIQUE,

    -- Vérifier que l'année de publication est positive
    annee_publication SMALLINT NOT NULL CHECK (annee_publication > 0),

    -- Empêcher un nombre d'exemplaires négatif
    nombre_exemplaires INT NOT NULL CHECK (nombre_exemplaires >= 0)
);


-- Création de la table categories
CREATE TABLE categories (
    -- Identifiant unique de la catégorie
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,

    -- Libellé obligatoire et description facultative
    libelle VARCHAR(100) NOT NULL,
    description TEXT
);


-- Création de la table prets
CREATE TABLE prets (
    id_pret INT PRIMARY KEY AUTO_INCREMENT,

    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,

    -- NULL si l'ouvrage n'est pas encore retourné
    date_retour_reelle DATE NULL,

    -- Chaque prêt concerne un adhérent et un ouvrage
    id_adherent INT NOT NULL,
    id_ouvrage INT NOT NULL,

    -- Empêcher la suppression d'un adhérent ayant des prêts
    FOREIGN KEY (id_adherent) REFERENCES adherents(id_adherent) ON DELETE RESTRICT,

    -- Empêcher la suppression d'un ouvrage ayant des prêts
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrage) ON DELETE RESTRICT,

    -- Vérifier la cohérence des dates de retour
    CHECK (date_retour_prevue >= date_sortie),
    CHECK (date_retour_reelle >= date_sortie)
);


-- Table pivot pour gérer la relation N:N entre ouvrages et catégories
CREATE TABLE ouvrage_categorie (
    id_ouvrage INT NOT NULL,
    id_categorie INT NOT NULL,

    -- Clé primaire composée pour éviter les associations en double
    PRIMARY KEY (id_categorie, id_ouvrage),

    -- Supprimer automatiquement les associations d'un ouvrage supprimé
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrage) ON DELETE CASCADE,

    -- Empêcher la suppression d'une catégorie liée à un ouvrage
    FOREIGN KEY (id_categorie) REFERENCES categories(id_categorie) ON DELETE RESTRICT
);