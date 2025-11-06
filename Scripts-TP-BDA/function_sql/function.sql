-- syntaxe d'une fonction en sql

CREATE FUNCTION nomDeLaFonction  ([ftype.....])
  -- or 
  CREATE OR REPLACE FUNCTION nomDeLaFonction( [ftype] ...)
  RETURNS rType AS $$
     -- La definition de la fonction se fera ici.
$$
LANGUAGE 'langName';

--exemple:supprimer les  candidats qui ont des points >=290

CREATE FUNCTION supprimeAdmis()
 RETURNS void  AS  '
    DELETE FROM candidat WHERE points >= 290;
 '
 LANGUAGE SQL;

--Verification :Appel de la fonction cree
SELECT supprimeAdmis();

-- Type de bases
CREATE FUNCTION un()               CREATE FUNCTION un()
RETURNS integer AS $$             RETURNS integer AS                                
 SELECT 1 AS resultat;              ' SELECT 1 AS resultat;'   
 $$                                LANGUAGE SQL;
LANGUAGE SQL;
 
 --appel de la fonction
 SELECT un();

------------------------------------------------------
 CREATE OR REPLACE FUNCTION plusDix( int )
RETURNS integer AS $$
SELECT $1 +10 AS resultat;
$$ LANGUAGE SQL;

-- appel de fonction 
SELECT plusDix(9);



--tp exo2-------------------------------------------
--1) 
CREATE OR REPLACE FUNCTION  taxe( NUMERIC )
RETURNS NUMERIC AS $$
SELECT round( ( $1 *6)/100,2);
$$LANGUAGE SQL;

--appel fonction
SELECT taxe(100.0);


-- 2)
CREATE  OR REPLACE FUNCTION  salutation_0( nomUser varchar(50) )
  RETURNS text AS $$
  DECLARE 
    heure_actuel int :=TO_CHAR(NOW(),'HH24')::integer;
   BEGIN 
         if( heure_actuel> 15)  then 
              return    'Bonsoir' ||' ' || $1;
         else
              return   'Bonjour'|| ' ' ||$1;
          end if;

   END;
  $$LANGUAGE plpgsql;

-- 3) 
 CREATE OR REPLACE FUNCTION salutation_1(  nomUser varchar(50),OUT sortie text)
 AS $$ 
 DECLARE 
    heure_actuel int :=TO_CHAR(NOW(),'HH24')::integer;
 BEGIN 
         if( heure_actuel> 15)  then 
               sortie:=   'Bonsoir' ||' ' || $1;
         else
              sortie :=  'Bonjour'|| ' ' ||$1;
          end if;

 END;
$$LANGUAGE plpgsql;
 
--4
  CREATE  OR REPLACE FUNCTION  salutation_2( nomUser varchar(50) )
  RETURNS text AS $$
  DECLARE 
    heure_actuel int :=EXTRACT ( HOUR FROM NOW());
   BEGIN 
         if( heure_actuel> 15)  then 
              return    'Bonsoir' ||' ' || $1;
         else
              return   'Bonjour'|| ' ' ||$1;
          end if;  

   END;
  $$LANGUAGE plpgsql;
  --5)
  CREATE OR REPLACE  FUNCTION salutation_3(  nomUser varchar(50))
  RETURNS  text as  $$
  SELECT 
  CASE WHEN  EXTRACT( HOUR FROM NOW()) <15
   THEN  'Bonjour' ||' ' || nomUser
   ELSE  'Bonsoir'|| ' ' || nomUser
   END ;
  $$ LANGUAGE SQL;


---6)
CREATE TABLE  Produit(
     idProd INTEGER,
     nom VARCHAR(50),
     prix  NUMERIC(8,2),
     poids FLOAT
);
INSERT INTO Produit VALUES (45,'lait',14.17,6);
INSERT INTO Produit VALUES (47,'sucre',1.96,2);
INSERT INTO Produit VALUES (45,'beurre',5.86,4);

SELECT  *  ,  round(taxe(prix),2) as taxes ,  round(prix+ taxe(prix),2) as TTC 
FROM Produit;