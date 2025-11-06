CREATE SCHEMA IF NOT EXISTS cours;
SET SEARCH_PATH TO cours;



DROP TABLE IF EXISTS Artiste CASCADE;

CREATE TABLE Artiste
    (
        id_artiste SERIAL,
        nom VARCHAR(255) NOT NULL,
        pays VARCHAR(255) NOT NULL,
        annee_depart INTEGER NOT NULL,
		id_groupe INTEGER,
        CONSTRAINT Artiste_cc0 PRIMARY KEY (id_artiste),
		CONSTRAINT Artiste_cr0 FOREIGN KEY (id_groupe) REFERENCES Artiste(id_artiste)
    );

DROP TABLE IF EXISTS Album CASCADE;

CREATE TABLE Album
    (
        id_album SERIAL,
        --id_artiste INTEGER,
        nom VARCHAR(255) NOT NULL,
        annee_parution INTEGER NOT NULL,
        -- date_maj DATE,
        CONSTRAINT Album_cc0 PRIMARY KEY (id_album)
        --CONSTRAINT Album_cr0 FOREIGN KEY (id_artiste) REFERENCES Artiste(id_artiste)
    );

DROP TABLE IF EXISTS ArtisteAlbum CASCADE;
CREATE TABLE ArtisteAlbum
	(
		id_artiste INTEGER,
		id_album INTEGER,
		CONSTRAINT ArtisteAlbum_cc0 PRIMARY KEY (id_artiste, id_album),
		CONSTRAINT ArtisteAlbum_cr0 FOREIGN KEY (id_artiste) REFERENCES Artiste (id_artiste),
		CONSTRAINT ArtisteAlbum_cr1 FOREIGN KEY (id_album) REFERENCES Album (id_album)
	);


INSERT INTO Artiste
    (nom, pays, annee_depart)
    VALUES
    ('Eminem', 'USA', 1996),
	('Drake', 'USA', 2010),
	('Nicki Minaj', 'USA', 2010),
    ('Psy', 'Korée du Sud', 2001),
    ('Kendrick Lamar', 'USA', 2011),
    ('Wu-Tang Clan', 'USA', 1992),
    ('Bruno Mars', 'USA', 2010),
    ('Cardi B', 'USA', 2018),
	('Royce da 5''9', 'USA', 2002),
	('Jay-Z', 'USA', 1996);


INSERT INTO Album
	(nom, annee_parution)
	VALUES
	('Infinite', 1996),
	('Kamikaze', 2018),
	('Hell: the sequel', 2011),
	('36 Chambers', 1994),
  ('Thank me later', 2010),
  ('36 Chambers', 1995),
  ('Pink Friday', 2010),
  ('36 Chambers', 1993),
  ('36 Chambers - &*(%&$")(*&# Version', 1993),
  ('Reasonable Doubt', 1996),
  ('4:44', 2017);



INSERT INTO ArtisteAlbum
	(id_artiste, id_album)
	VALUES
	(1, 1), (1,2), (1,3), (9, 3), (3, 7), (2, 5), (6, 8), (6, 9), (10, 10), (10, 11);



 
	
	


