USE bibliotheque_stats;

SELECT
	EXTRACT(YEAR FROM e.date_emprunt) AS annee
	,EXTRACT(MONTH FROM e.date_emprunt) AS mois
	,COUNT(*) AS nb_emprunts
	,COUNT(e.date_retour) AS nb_retours
FROM EMPRUNT e
WHERE EXTRACT(YEAR FROM e.date_emprunt)=2023
GROUP BY
	EXTRACT(YEAR FROM e.date_emprunt)
	,EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee,mois;

WITH disponibilite AS (
	SELECT
		COUNT(*) AS total_ouvrages
		,SUM(CASE WHEN disponible THEN 1 ELSE 0 END) AS nb_disponibles
	FROM OUVRAGE
)
SELECT
	EXTRACT(YEAR FROM e.date_emprunt) AS annee
	,EXTRACT(MONTH FROM e.date_emprunt) AS mois
	,COUNT(*) AS nb_emprunts
	,COUNT(e.date_retour) AS nb_retours
	,d.total_ouvrages
	,d.nb_disponibles
	,ROUND(d.nb_disponibles * 100.0 / d.total_ouvrages,2) AS taux_disponibilite
FROM EMPRUNT e
CROSS JOIN disponibilite d
WHERE EXTRACT(YEAR FROM e.date_emprunt)=2023
GROUP BY
	EXTRACT(YEAR FROM e.date_emprunt)
	,EXTRACT(MONTH FROM e.date_emprunt)
	,d.total_ouvrages
	,d.nb_disponibles
ORDER BY annee,mois;

SELECT
	m.nom AS membre
	,COUNT(e.id) AS nb_emprunts
	,SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL 12 MONTH
GROUP BY m.nom;

SELECT
	m.nom AS membre
	,COUNT(e.id) AS nb_emprunts
	,SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours
	,ROUND(
		SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id)
		,2
	) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL 12 MONTH
GROUP BY m.nom
HAVING COUNT(e.id) > 0;

SELECT
	m.nom AS membre
	,COUNT(e.id) AS nb_emprunts
	,SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours
	,ROUND(
		SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id)
		,2
	) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL 12 MONTH
GROUP BY m.nom
HAVING COUNT(e.id) > 0
ORDER BY nb_emprunts DESC
LIMIT 10;

SELECT
	m.nom AS membre
	,COUNT(e.id) AS nb_emprunts
	,SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours
	,ROUND(
		SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id)
		,2
	) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL 12 MONTH
GROUP BY m.nom
HAVING COUNT(e.id) > 0
	AND SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id) >= 50
ORDER BY nb_emprunts DESC
LIMIT 10;

CREATE INDEX idx_emprunt_date ON EMPRUNT(date_emprunt);

CREATE INDEX idx_emprunt_membre_date ON EMPRUNT(id_membre,date_emprunt);

EXPLAIN SELECT COUNT(*) FROM EMPRUNT WHERE EXTRACT(YEAR FROM date_emprunt)=2023;

EXPLAIN SELECT COUNT(*) FROM EMPRUNT WHERE date_emprunt >= '2023-01-01' AND date_emprunt < '2024-01-01';

EXPLAIN ANALYZE
SELECT m.nom,COUNT(e.id)
FROM MEMBRE m
JOIN EMPRUNT e ON m.id=e.id_membre
GROUP BY m.nom;

WITH agr_jour AS (
	SELECT DATE(date_emprunt) AS jour,COUNT(*) AS nb
	FROM EMPRUNT
	GROUP BY DATE(date_emprunt)
)
SELECT EXTRACT(MONTH FROM jour) AS mois,SUM(nb) AS total
FROM agr_jour
GROUP BY EXTRACT(MONTH FROM jour);
