📊 PROJET 2 — RH Analytics
Analyse stratégique des effectifs et de la performance
1️⃣ Contexte du projet

Dans ce projet, j’ai travaillé comme Analyste SQL RH au sein d’une entreprise fictive appelée DataLendo.

L’objectif était d’analyser les données RH afin de :

Comprendre l’évolution des effectifs

Mesurer le turnover

Analyser la performance des employés

Étudier la rétention par cohorte

Produire des KPIs exploitables par la direction RH

📌 Environnement simulé

~1 500 employés

10 départements

3 années d’historique de performance (trimestrielle)

~200 départs enregistrés

2️⃣ Objectifs Business

Les objectifs RH étaient les suivants :

Mesurer l’effectif actif actuel

Calculer le turnover sur 12 mois

Identifier les départements à risque

Analyser la performance moyenne par département

Segmenter les employés par niveau de performance

Étudier la rétention par cohorte d’embauche

Identifier les top performers

Détecter les employés sans feedback

🎯 Finalité

Aider la direction RH à prendre des décisions sur :

Recrutement

Rétention

Formation

Budget salarial

Management des équipes

3️⃣ Données utilisées
📁 Table employes

id_employe

nom

prenom

poste

departement_id

date_embauche

date_depart

salaire

anciennete (ajoutée)

cohorte_embauche (ajoutée)

📁 Table departements

id_departement

nom_departement

manager

budget

📁 Table performances

id_performance

id_employe

date_evaluation

score

objectifs_atteints

📁 Table turnover

id_depart

id_employe

date_depart

type_depart (volontaire / involontaire)

anciennete

4️⃣ Outils et technologies

💾 SQL (PostgreSQL)

🗂️ Git & GitHub

📊 Fonctions utilisées :

SELECT

JOIN

GROUP BY

CASE WHEN

WINDOW FUNCTIONS

VIEWS

Fonctions DATE (AGE, EXTRACT, INTERVAL)

Agrégations (AVG, COUNT, SUM)

5️⃣ Transformations & Enrichissement des données
🔹 1. Calcul de l’ancienneté
ALTER TABLE employes
ADD COLUMN anciennete INT;

UPDATE employes
SET anciennete =
EXTRACT(YEAR FROM AGE(COALESCE(date_depart, CURRENT_DATE), date_embauche));

🎯 Utilité :

Segmentation Junior / Senior

Analyse du turnover par ancienneté

Étude des profils expérimentés

🔹 2. Création des cohortes d’embauche
ALTER TABLE employes
ADD COLUMN cohorte_embauche INT;

UPDATE employes
SET cohorte_embauche = EXTRACT(YEAR FROM date_embauche);

🎯 Utilité :

Analyse de rétention

Étude de fidélité par génération d’embauche

🔹 3. Création de VIEW — performance moyenne
CREATE VIEW performance_moyen AS
SELECT id_employe,
ROUND(AVG(score), 2) AS score_moyen
FROM performances
GROUP BY id_employe;

🎯 Utilité :

Centraliser le calcul

Réutilisable dans plusieurs analyses

Simplifie les requêtes

🔹 4. Création de VIEW — segmentation performance
CREATE VIEW performance_categorie AS
SELECT 
  id_employe,
  score_moyen,
  CASE 
    WHEN score_moyen < 60 THEN 'faible'
    WHEN score_moyen BETWEEN 60 AND 80 THEN 'moyenne'
    ELSE 'élevé'
  END AS categorie_performance
FROM performance_moyen;

🎯 Utilité :

Segmentation automatique

Utilisable en dashboard

Support décisionnel RH

6️⃣ Analyses réalisées (Questions Business)

Principales analyses produites :

Effectif actif actuel
→ Nombre d’employés avec date_depart IS NULL

Turnover sur 12 mois
→ Analyse des départs récents

Départements avec le plus fort turnover
→ Identification des zones à risque

Salaire moyen par département
→ Analyse d’équité salariale

Top 10 employés sur 3 derniers trimestres
→ Identification des talents clés

Employés les moins performants
→ Détection besoin formation

Rétention par cohorte
→ Analyse stratégique long terme

Proportion départ volontaire vs involontaire
→ Comprendre si problème organisationnel

Employés sans feedback cette année
→ Audit de management

KPIs consolidés par département et cohorte
→ Tableau résumé stratégique

7️⃣ Résultats & Insights stratégiques (exemples)

Certains départements présentent un turnover supérieur à la moyenne

Les cohortes récentes montrent une rétention plus faible

Les employés avec faible performance sont concentrés dans certains départements

Une partie des employés n’a pas reçu d’évaluation cette année

🎯 Ces insights permettent :

Ajustement des pratiques managériales

Mise en place de plans de rétention

Revue des politiques salariales

Amélioration du suivi performance

🏆 Ce que démontre ce projet

Ce projet montre ma capacité à :

✔ Travailler sur des données volumineuses
✔ Construire des KPIs métier
✔ Utiliser SQL avancé
✔ Traduire des données en décisions stratégiques
✔ Structurer un projet analytique professionnel

👤 Auteur

Ange N'Guessan
Data Analyst (SQL)

🔎 Spécialisation

SQL Analytics

Analyse RH

KPI & Reporting

Data Cleaning & Transformation

🎯 Objectif professionnel

Mettre la donnée au service de la prise de décision stratégique.