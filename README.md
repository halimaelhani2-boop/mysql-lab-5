# Lab 5 — Agrégation, groupements et analyses

> Analyse des emprunts d'une bibliothèque : fonctions d'agrégation, `GROUP BY`, `HAVING`, `CASE`, CTE, regroupements multiples, rapport mensuel, membres les plus actifs et optimisation.

---

## 1. Fiche technique

| Élément | Valeur |
|---|---|
| SGBD | MySQL 8.0 |
| Base(s) | `bibliotheque_stats` |
| Client | `mysql` en ligne de commande |
| Objectif | Transformer 80 emprunts en statistiques |

## 2. Organisation du dépôt

| Chemin | Rôle |
|---|---|
| `sql/structure.sql` | Base `bibliotheque_stats` |
| `sql/jeu_de_donnees.sql` | 8 auteurs, 23 ouvrages, 12 membres, 80 emprunts |
| `sql/statistiques.sql` | Agrégats, groupements, jointures, CTE, NULL |
| `sql/exercices.sql` | Rapport mensuel 2023, top 10 des membres, optimisation |

## 3. Procédure d'exécution

1. `mysql --user=root --password < sql/structure.sql`
2. `mysql --user=root --password bibliotheque_stats < sql/jeu_de_donnees.sql`
3. `mysql --user=root --password bibliotheque_stats < sql/statistiques.sql`
4. `mysql --user=root --password bibliotheque_stats < sql/exercices.sql`

## 4. Résultats obtenus

| Test | Résultat |
|---|---|
| Mois le plus chargé en 2023 | juillet : 10 emprunts, 7 retours |
| Taux de disponibilité | 82,61 % (19 ouvrages sur 23) |
| Membre le plus actif | Yassine Petit : 8 emprunts, 75 % de retours |
| Filtre par plage de dates | utilise l'index (`range`) |

## 5. Conformité à l'énoncé

- [x] COUNT, SUM, AVG, MIN, MAX
- [x] GROUP BY et HAVING
- [x] Agrégats avec jointures et CASE
- [x] Sous-requêtes et CTE
- [x] Rapport mensuel 2023
- [x] Top 10 des membres actifs
- [x] Index et EXPLAIN

## 6. Remarques

- `WHERE` filtre les lignes, `HAVING` filtre les groupes.
- `GROUPING SETS` de l'énoncé devient trois `GROUP BY` réunis par `UNION ALL`, la vue matérialisée une requête `WITH`.

---

Environnement de test : MySQL 8.0.
