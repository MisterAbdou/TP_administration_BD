-- les clients qui habitent a dakar
CREATE VIEW clientDeDakar AS
 SELECT * 
 FROM client
 WHERE Ville ='Dakar';

--le client qui a fait le plus grand nombre de commandes
--CREATION D'UNE VIEW
CREATE VIEW nbCommandesParClient AS
SELECT  codeClient , COUNT (*) AS nbCommandes
FROM  Commande
GROUP BY codeClient;

--requete de la question ci-dessus
 SELECT codeClient
 FROM    nbCommandesParClient
 WHERE nbCommandes= ( 
                        SELECT MAX(nbCommandes)
                        FROM nbCommandesParClient
                    );

--creation de la vue pour la personne qui definit la commande

CREATE VIEW defCommande
AS SELECT   numCommandes, dateCommandes
FROM Commande
WHERE numCommandes is NULL AND codeClient is NULL;

--definir une nouvelle commande
 INSERT INTO defCommande  VALUES ( 'CO7','#04/04/2024');

 --supprimer une commande non attribuee
DELETE FROM defCommande 
 WHERE numCommandes= 'CO8';
 

 -- modifier une commande non attribuee
UPDATE defCommande
SET dateCommandes=dateCommandes+1 
WHERE numCommandes='CO7';

--connaitre les commandes non attribuees
 SELECT * 
 FROM defCommande;

 --creation de la vue pour la personne qui affecte une commande a un client

 CREATE VIEW attrCommandes
 AS SELECT codeClient,numCommandes,dateCommandes
 FROM  Commande;

 --attribuer une nouvelle commande a un client

 UPDATE attrCommandes
 SET codeClient=1 AND dateCommandes=#07/07/2025
 WHERE numCommandes='CO8' AND codeClient is NULL and dateCommandes is NULL;


--affectter un noueau client a une commande 
UPDATE attrCommandes
SET  codeClient=202
where numCommandes='C15';