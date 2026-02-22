-- Anncienneté des employés (en années)
ALTER TABLE employes -- modifie la table employes
ADD COLUMN anciennete INT; -- ajout de la colonne ancienneté

UPDATE employes
SET anciennete = 
EXTRACT(YEAR FROM AGE(COALESCE(date_depart, CURRENT_DATE), date_embauche));

-- Création de cohorte d'embauche

ALTER TABLE employes
ADD COLUMN cohorte_embauche INT; -- ajout de la colonne cohorte d'embauche

UPDATE employes
SET cohorte_embauche = EXTRACT(YEAR FROM date_embauche);

-- Création de vue /Score_moyen par employé

CREATE VIEW performance_moyen AS
SELECT 
  id_employe,
  ROUND(AVG(score), 2) AS score_moyen
FROM performances
GROUP BY id_employe;

-- Création de VIEW de categorie de performance

CREATE VIEW performance_categorie AS
SELECT 
  p.id_employe,
  p.score_moyen,
  CASE 
    WHEN p.score_moyen < 60 THEN 'faible'
    WHEN p.score_moyen BETWEEN 60 AND 80 THEN 'moyenne'
    ELSE 'élevé'
  END AS categorie_performance
FROM performance_moyen p;