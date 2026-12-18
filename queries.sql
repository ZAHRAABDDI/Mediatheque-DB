-- Sélectionner la base de données
USE mediatheque;

-- Requête 1 : Afficher les adhérents actifs
SELECT * FROM adherents 
where statut = 'actif';

-- Requête 2 : Afficher les ouvrages par ordre alphabétique
SELECT * FROM ouvrages
ORDER BY titre ASC;

-- Requête 3 : Afficher les 5 ouvrages ayant le plus d'exemplaires
SELECT * FROM ouvrages
ORDER BY nombre_exemplaires DESC
 LIMIT 5 ;

-- Requête 4 : Afficher les prêts en retard avec les noms des adhérents et les dates de retour prévues
 SELECT adherents.nom , adherents.prenom , prets.date_retour_prevue
 FROM adherents INNER JOIN prets 
 ON adherents.id_adherent = prets.id_adherent
 INNER JOIN ouvrages 
 ON ouvrages.id_ouvrage = prets.id_ouvrage 
 where prets.date_retour_prevue < CURDATE() AND prets.date_retour_reelle is NULL;

-- Requête 5 : Afficher les ouvrages jamais empruntés
SELECT ouvrages.titre 
FROM ouvrages LEFT JOIN prets
ON ouvrages.id_ouvrage = prets.id_ouvrage
where prets.date_sortie IS NULL;

-- Requête 6 : Afficher les ouvrages les plus demandés en comptant les prêts par ouvrage et en les triant par ordre décroissant (DESC)
SELECT ouvrages.titre,COUNT(*) AS totale_prets
FROM ouvrages INNER JOIN prets
on ouvrages.id_ouvrage = prets.id_ouvrage
GROUP BY ouvrages.id_ouvrage
ORDER BY totale_prets DESC;

-- Requête 7 : Afficher le nombre de prêts effectués par chaque adhérent
SELECT adherents.nom,adherents.prenom ,COUNT(prets.id_adherent) AS adherents_total_prets
FROM adherents LEFT JOIN prets
ON adherents.id_adherent = prets.id_adherent
GROUP BY adherents.id_adherent
ORDER BY adherents_total_prets DESC;

-- Requête 8 : Calculer le nombre total d'exemplaires par catégorie
SELECT categories.libelle,SUM(ouvrages.nombre_exemplaires) AS Total_exemplaires 
FROM ouvrages INNER JOIN ouvrage_categorie
ON ouvrages.id_ouvrage = ouvrage_categorie.id_ouvrage
INNER JOIN categories
ON ouvrage_categorie.id_categorie = categories.id_categorie 

GROUP BY categories.id_categorie
ORDER by Total_exemplaires DESC;

-- Requête 9 : Calculer la durée moyenne des prêts retournés
SELECT AVG(DATEDIFF(date_retour_reelle,date_sortie)) AS duree_moyenne
FROM prets 
where date_retour_reelle IS NOT NULL;

-- Requête 10 : Afficher les adhérents ayant effectué au moins deux prêts
SELECT adherents.nom,adherents.prenom, COUNT(prets.id_pret) AS total_prets
FROM adherents INNER JOIN prets 
ON adherents.id_adherent = prets.id_adherent
GROUP BY adherents.id_adherent
HAVING(COUNT(prets.id_pret)) >= 2 
ORDER BY total_prets DESC;