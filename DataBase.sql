
--Création de Base de donées--

CREATE TABLE Clients(
    NumClient INT PRIMARY KEY,
    NomClient Varchar(50) NOT NULL,
    PrenomClient Varchar(50),
    adress varchar(50),
    Ville varchar(50),
    tel varchar(50)
);

CREATE TABLE Compteur(
    numCompteur NUMBER PRIMARY KEY,
    marque varchar(50)
);

CREATE TABLE Abonnement(
    numAbonnement NUMBER PRIMARY KEY,
    dateAbonnement DATE,
    NumClient NUMBER NOT NULL,
    numCompteur NUMBER NOT NULL UNIQUE,
    adresseAbonnement VARCHAR2(100),

    CONSTRAINT fk_abo_client FOREIGN KEY (NumClient) REFERENCES Clients(NumClient),
    CONSTRAINT fk_abo_compteur FOREIGN KEY (numCompteur) REFERENCES Compteur(numCompteur)
);


CREATE TABLE Facture(
    numFacture NUMBER PRIMARY KEY,
    dateFacture DATE,
    numAbonnement NUMBER NOT NULL,
    ancienIndexCompteur NUMBER,
    nouvelIndexCompteur NUMBER,
    consommationEnkWh NUMBER,
    dateDebutPeriodeDeConsommation DATE,
    dateFinPeriodeDeConsommation DATE,
    montant NUMBER(10,2),
    dateLimiteDePaiement DATE,
    Statut NUMBER(1) DEFAULT 0 CHECK (Statut IN (0, 1)),
    CONSTRAINT fk_fact_abo FOREIGN KEY (numAbonnement) REFERENCES Abonnement(numAbonnement)
);


CREATE TABLE Paiement (
    numPaiement NUMBER PRIMARY KEY,
    numFacture NUMBER NOT NULL,
    datePaiement DATE,
    montantPaye NUMBER(10,2),

    CONSTRAINT fk_paie_fact FOREIGN KEY (numFacture) REFERENCES Facture(numFacture)
);
  

CREATE TABLE TrancheDeConsommation (
    numTranche NUMBER PRIMARY KEY,
    borneInfConsommationTranche NUMBER NOT NULL,
    borneSupConsommationTranche NUMBER NOT NULL,
    tarifPourUnKWh NUMBER(6,2) NOT NULL
);

