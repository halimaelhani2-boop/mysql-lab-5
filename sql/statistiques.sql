USE bibliotheque_stats;

SELECT COUNT(*) AS total_emprunts FROM EMPRUNT;

SELECT COUNT(date_retour) AS emprunts_retournes FROM EMPRUNT;

SELECT SUM(TIMESTAMPDIFF(DAY,date_emprunt,date_retour)) AS total_jours_emprunt FROM EMPRUNT;

SELECT AVG(annee_publication) AS annee_moyenne FROM OUVRAGE;

SELECT MIN(annee_publication) AS annee_min,MAX(annee_publication) AS annee_max
FROM OUVRAGE;

SELECT a.nom AS auteur,COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id=ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage=o.id
GROUP BY a.nom
ORDER BY nombre_ouvrages DESC;

SELECT a.nom AS auteur,COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id=ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage=o.id
GROUP BY a.nom
HAVING COUNT(o.id) > 2
ORDER BY nombre_ouvrages DESC;

SELECT m.nom AS membre,COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
JOIN OUVRAGE o ON e.id_ouvrage=o.id
WHERE o.disponible=TRUE
GROUP BY m.nom
HAVING COUNT(e.id) > 3;

SELECT
	EXTRACT(YEAR FROM e.date_emprunt) AS annee
	,EXTRACT(MONTH FROM e.date_emprunt) AS mois
	,COUNT(*) AS nb_emprunts
FROM EMPRUNT e
GROUP BY
	EXTRACT(YEAR FROM e.date_emprunt)
	,EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee,mois;

SELECT
	o.categorie
	,COUNT(*) AS total_ouvrages
	,SUM(CASE WHEN o.disponible THEN 1 ELSE 0 END) AS disponibles
	,ROUND(SUM(CASE WHEN o.disponible THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS taux_disponibilite
FROM OUVRAGE o
GROUP BY o.categorie
ORDER BY taux_disponibilite DESC;

SELECT
	m.nom AS membre
	,SUM(CASE WHEN e.date_retour IS NULL THEN 1 ELSE 0 END) AS emprunts_en_cours
	,SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS emprunts_retournes
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
GROUP BY m.nom;

SELECT
	o.titre
	,COUNT(e.id) AS nb_emprunts
FROM OUVRAGE o
JOIN EMPRUNT e ON o.id=e.id_ouvrage
GROUP BY o.titre
HAVING COUNT(e.id) > (
	SELECT AVG(nb) FROM (
		SELECT COUNT(*) AS nb
		FROM EMPRUNT
		GROUP BY id_ouvrage
	) AS stats
);

SELECT
	m.nom
	,COUNT(e.id) AS nb_emprunts
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
GROUP BY m.nom
HAVING COUNT(e.id) > (
	SELECT COUNT(*) / COUNT(DISTINCT id_membre)
	FROM EMPRUNT
);

WITH stats_emprunts AS (
	SELECT
		id_ouvrage
		,COUNT(*) AS nb_emprunts
	FROM EMPRUNT
	GROUP BY id_ouvrage
)
SELECT
	o.titre
	,s.nb_emprunts
FROM stats_emprunts s
JOIN OUVRAGE o ON s.id_ouvrage=o.id
WHERE s.nb_emprunts > (SELECT AVG(nb_emprunts) FROM stats_emprunts)
ORDER BY s.nb_emprunts DESC;

SELECT COUNT(DISTINCT id_membre) AS nb_membres_actifs
FROM EMPRUNT;

SELECT
	EXTRACT(YEAR FROM date_emprunt) AS annee
	,SUM(CASE WHEN date_retour IS NULL THEN 1 ELSE 0 END) AS non_retournes
	,AVG(CASE WHEN date_retour IS NOT NULL THEN
			TIMESTAMPDIFF(DAY,date_emprunt,date_retour)
		ELSE NULL END) AS duree_moyenne_retour
FROM EMPRUNT
GROUP BY EXTRACT(YEAR FROM date_emprunt);

SELECT
	MIN(date_emprunt) AS premier_emprunt
	,MAX(date_emprunt) AS dernier_emprunt
	,TIMESTAMPDIFF(DAY,MIN(date_emprunt),MAX(date_emprunt)) AS duree_activite_jours
FROM EMPRUNT;

SELECT categorie,NULL AS annee_publication,COUNT(*) AS nb_ouvrages
FROM OUVRAGE GROUP BY categorie
UNION ALL
SELECT NULL,annee_publication,COUNT(*)
FROM OUVRAGE GROUP BY annee_publication
UNION ALL
SELECT categorie,annee_publication,COUNT(*)
FROM OUVRAGE GROUP BY categorie,annee_publication
UNION ALL
SELECT NULL,NULL,COUNT(*)
FROM OUVRAGE;

CREATE TABLE test_null (valeur INT);
INSERT INTO test_null VALUES (10),(20),(NULL),(30);

SELECT
	COUNT(*) AS total_lignes
	,COUNT(valeur) AS non_null
	,AVG(valeur) AS moyenne
	,SUM(valeur) AS somme
FROM test_null;

SELECT SUM(COALESCE(valeur,0)) AS somme_sure
FROM test_null;

SELECT
	AVG(CASE WHEN date_retour IS NOT NULL THEN
			TIMESTAMPDIFF(DAY,date_emprunt,date_retour)
		ELSE NULL END) AS duree_moyenne
FROM EMPRUNT;
