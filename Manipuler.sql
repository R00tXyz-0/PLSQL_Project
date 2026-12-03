--2--

CREATE VIEW FactureNonPayee_2016 AS 
SELECT numAbonnement, count(*) as nbfacteurpayee
FROM Facture
WHERE Statut = 0 AND EXTRACT(YEAR FROM dateFacture) = 2016
GROUP BY numAbonnement;


--3-- 

SELECT numCompteur
FROM Compteur 
WHERE marque LIKE 'S%M'; 


--4-- 

SELECT c.NomClient, cpm.marque
FROM Abonnement a
JOIN Client c ON a.NumClient = c.NumClient
JOIN Compteur cmp ON a.numCompteur = cmp.NumCompteur
WHERE EXTRACT(YEAR FROM Abonnement) = 2016;


--5-- 


DELETE FROM Abonnement WHERE NumAbonnement IN (
SELECT numAbonnement
FROM Facture 
WHERE Statut = 0 AND EXTRACT(YEAR FROM dateFacture) = 2016
GROUP BY NumAbonnement 
HAVING COUNT(*) > 3
);



