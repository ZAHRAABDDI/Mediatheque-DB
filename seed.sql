-- Sélectionner la base de données
USE mediatheque;

-- Insérer les catégories
INSERT INTO
    categories (libelle, description)
VALUES
    ('Informatique', 'Livres sur la programmation'),
    ('Science', 'livres scientifique'),
    ('Histoire', 'Livres historiques'),
    ('Éducation', 'Livres pédagogiques'),
    (
        'Développement personnel',
        'Livres sur la motivation et la confiance en soi'
    );

-- Insérer les ouvrages
INSERT INTO
    ouvrages (
        titre,
        auteur,
        ISBN,
        annee_publication,
        nombre_exemplaires
    )
VALUES
    -- Développement personnel
    (
        'Atomic Habits',
        'James Clear',
        '9780735211292',
        2018,
        5
    ),
    (
        'Père riche, père pauvre',
        'Robert T. Kiyosaki',
        '9782892259551',
        2017,
        4
    ),
    (
        'Les 7 habitudes',
        'Stephen Covey',
        '9780743269513',
        2004,
        3
    ),
    (
        'Le Pouvoir du moment présent',
        'Eckhart Tolle',
        '9781577314806',
        2004,
        6
    ),
    -- Informatique
    (
        'Clean Code',
        'Robert C. Martin',
        '9780132350884',
        2008,
        5
    ),
    (
        'Apprendre SQL',
        'Alan Beaulieu',
        '9781492057611',
        2020,
        8
    ),
    (
        'Apprendre Python',
        'Mark Lutz',
        '9781449355739',
        2013,
        4
    ),
    (
        'Eloquent JavaScript',
        'Marijn Haverbeke',
        '9781593279509',
        2018,
        6
    ),
    -- Science
    (
        'Une brève histoire du temps',
        'Stephen Hawking',
        '9780553380163',
        1988,
        3
    ),
    ('Cosmos', 'Carl Sagan', '9780345539434', 1980, 5),
    (
        'L''Origine des espèces',
        'Charles Darwin',
        '9780140432053',
        1859,
        2
    ),
    (
        'Le Monde des sciences',
        'Ahmed Alami',
        '9781234567897',
        2020,
        4
    ),
    -- Histoire
    (
        'Histoire du Maroc',
        'Ahmed Alami',
        '9781234567903',
        2019,
        6
    ),
    (
        'Sapiens',
        'Yuval Noah Harari',
        '9780062316097',
        2015,
        4
    ),
    (
        'Les Civilisations anciennes',
        'Karim Amrani',
        '9781234567910',
        2021,
        3
    ),
    (
        'Histoire du monde',
        'Sara Bennani',
        '9781234567927',
        2022,
        5
    ),
    -- Éducation
    (
        'Apprendre à apprendre',
        'Sara Alami',
        '9781234567934',
        2021,
        5
    ),
    (
        'Les Méthodes pédagogiques',
        'Karim Bennani',
        '9781234567941',
        2020,
        3
    ),
    (
        'L''Éducation positive',
        'Salma Amrani',
        '9781234567958',
        2023,
        4
    ),
    (
        'Réussir ses études',
        'Ahmed Alaoui',
        '9781234567965',
        2024,
        7
    );

-- Associer les ouvrages à leurs catégories
INSERT INTO
    ouvrage_categorie (id_ouvrage, id_categorie)
VALUES
    -- Développement personnel
    (1, 5),
    (2, 5),
    (3, 5),
    (4, 5),
    -- Informatique
    (5, 1),
    (6, 1),
    (7, 1),
    (8, 1),
    -- Science
    (9, 2),
    (10, 2),
    (11, 2),
    (12, 2),
    -- Histoire
    (13, 3),
    (14, 3),
    (15, 3),
    (16, 3),
    -- Éducation
    (17,4),
    (18,4),
    (19,4),
    (20,4);

   -- Insérer les adhérents
    INSERT INTO adherents 
    (nom,prenom,email,telephone,date_inscription,statut)
    VALUES
    ('Alami', 'Sara', 'sara.alami@example.com', '0600000001', '2026-09-01', 'actif'),
    ('Amraoui', 'Anas', 'Anas.amraoui@example.com', '0600023001', '2026-09-01', 'actif'),
    ('Alaoui','Adam', 'alaoui.adam@example.com',NULL,'2026-12-11','suspendu'),
    ('Bennani', 'Salma', 'salma.bennani@example.com', '0600000004', '2026-09-15', 'actif'),
    ('Amrani', 'Youssef', 'youssef.amrani@example.com', '0600000005', '2026-10-01', 'actif'),
    ('Idrissi', 'Imane', 'imane.idrissi@example.com', NULL, '2026-10-12', 'actif'),
    ('Berrada', 'Omar', 'omar.berrada@example.com', '0600000007', '2026-10-20', 'suspendu'),
    ('Naciri', 'Hajar', 'hajar.naciri@example.com', '0600000008', '2026-11-05', 'actif'),
    ('Mansouri', 'Hamza', 'hamza.mansouri@example.com', NULL, '2026-11-15', 'actif'),
    ('Fassi', 'Nour', 'nour.fassi@example.com', '0600000010', '2026-12-01', 'actif');
    
    -- Insérer les prêts
    INSERT INTO prets
    (date_sortie,date_retour_prevue,date_retour_reelle,id_adherent,id_ouvrage)
    VALUES
    -- Prêts en cours
    ('2026-12-15', '2026-12-29', NULL, 1, 5),
    ('2026-12-01', '2026-12-20', NULL, 8, 5),
    ('2026-12-12', '2026-12-26', NULL, 2, 6),
    ('2026-12-10', '2026-12-24', NULL, 4, 9),
    ('2026-12-14', '2026-12-28', NULL, 5, 13),

    -- Prêts en retard
    ('2026-10-21', '2026-11-04', NULL, 7, 2),
    ('2026-11-10', '2026-11-24', NULL, 6, 3),
    ('2026-11-20', '2026-12-04', NULL, 9, 7),
    ('2026-12-01', '2026-12-14', NULL, 10, 10),
    ('2026-11-25', '2026-12-09', NULL, 2, 14),

    -- Prêts retournés
    ('2026-09-05', '2026-09-19', '2026-09-17', 1, 1),
    ('2026-10-10', '2026-10-24', '2026-10-24', 5, 4),
    ('2026-10-15', '2026-10-29', '2026-11-02', 6, 8),
    ('2026-11-10', '2026-11-24', '2026-11-20', 8, 11),
    ('2026-12-02', '2026-12-16', '2026-12-12', 10, 17);