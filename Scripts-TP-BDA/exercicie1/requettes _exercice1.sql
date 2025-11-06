
 -- CREATION D'UNE TABLE VUE REGROUPANT LES PARENTS
CREATE VIEW Parent as
 (SELECT  M.numPersEnfant,M.numPersMere
 FROM MereDe M
UNION
SELECT  P.numPersEnfant,P.numPersPere
FROM PereDe P);


--1 )Quelles personnes ont au moins deux enfants
SELECT   Per.nomPers,Per.prenomPers, COUNT (P.numPersEnfant)
FROM Personne Per,Parent P
WHERE Per.numPers= P.numPersMere OR Per.numPers=P.numPersMere
GROUP BY Per.nomPers , Per.prenomPers
HAVING COUNT( P.numPersEnfant) >=2;
-- 2) quelles femmes sont grand-meres ? quels  hommes sont grands-peres

SELECT distinct ( P.nomPers, P.prenomPers)
FROM MereDe M, Personne P
WHERE M.numPersMere=P.numPers AND M.numPersEnfant in 
 ( SELECT  par.numPersMere
  FROM  Parent Par);

--3)  QUELS HOMME SONT  GRANDS-PERES

SELECT distinct ( P.nomPers, P.prenomPers)
FROM PereDe Per, Personne P
WHERE Per.numPersPere=P.numPers AND Per.numPersEnfant in 
 ( SELECT  par.numPersMere
  FROM  Parent Par);

 -- le pere de pape diallo
SELECT   p.nomPers,p.prenomPers
FROM Personne p ,PereDe per
WHERE p.numPers=per.numPersPere and per.numPersEnfant in ( SELECT numPers
                                                          FROM Personne
                                                           where nomPers='Diallo'and prenomPers='Pape');
 

 --- LES freres et soeur 
 SELECT P.nomPers,P.prenomPers
 FROM Personne P ,MereDe M
 WHERE P.numPers=M.numPersEnfant
 and M.numPersMere = (
        SELECT M2.numPersMere
        FROM Personne P1,MereDe M2
        WHERE P1.numPers=M2.numPersEnfant
         AND P1.nomPers='Sarr' and P1.prenomPers='Fatou'
 );