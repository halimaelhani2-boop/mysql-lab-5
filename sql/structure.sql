CREATE DATABASE bibliotheque_stats CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bibliotheque_stats;

CREATE TABLE AUTEUR (
	id  INT PRIMARY KEY
	,nom VARCHAR(100) NOT NULL
);

CREATE TABLE OUVRAGE (
	id                INT PRIMARY KEY
	,titre             VARCHAR(200) NOT NULL
	,disponible        BOOLEAN NOT NULL DEFAULT TRUE
	,annee_publication INT
	,categorie         VARCHAR(50)
);

CREATE TABLE AUTEUR_OUVRAGE (
	id_auteur  INT NOT NULL
	,id_ouvrage INT NOT NULL
	,PRIMARY KEY (id_auteur,id_ouvrage)
	,FOREIGN KEY (id_auteur)  REFERENCES AUTEUR(id)
	,FOREIGN KEY (id_ouvrage) REFERENCES OUVRAGE(id)
);

CREATE TABLE MEMBRE (
	id               INT PRIMARY KEY
	,nom              VARCHAR(100) NOT NULL
	,date_inscription DATE
);

CREATE TABLE EMPRUNT (
	id           INT PRIMARY KEY
	,id_membre    INT NOT NULL
	,id_ouvrage   INT NOT NULL
	,date_emprunt DATE NOT NULL
	,date_retour  DATE NULL
	,FOREIGN KEY (id_membre)  REFERENCES MEMBRE(id)
	,FOREIGN KEY (id_ouvrage) REFERENCES OUVRAGE(id)
);
