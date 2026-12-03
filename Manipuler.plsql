
CREATE OR REPLACE FUNCTION Recette_annuel_Par_Client(
    PNumClient Number,
    PYear NUMBER
) return NUMBER IS 
    RecetteAnnuel Number;
BEGIN 
    SELECT Nvl(Sum(F.montant), 0) into RecetteAnnuel
    FROM Facture F
    JOIN Abonnement a ON F.numAbonnement = a.numAbonnement
    WHERE a.NumClient = PNumClient AND EXTRACT(YEAR FROM f.dateFacture) = PYear;

    return RecetteAnnuel;
END;
/
-- set serveroutput On;
-- SELECT Recette_annuel_Par_Client(1, 2021) FROM DUAL;

CREATE OR REPLACE PROCEDURE Releve_Abonnement_Par_Periode (
    PNumAbonnnemet Number,
    P_DebutPeriode Date,
    P_FinPeriode Date
)  IS
    paye NUMBER;
    nonpaye NUMBER;w
    DATE_INVALIDE exception;
    ReleveAPP NUMBER;

BEGIN 
    If P_DebutPeriode > P_FinPeriode Then
        RAISE DATE_INVALIDE;
    End If;

    FOR f IN ( SELECT * FROM Facture 
        WHERE NumAbonnement = PNumAbonnnemet 
        AND dateFacture BETWEEN P_DebutPeriode AND P_FinPeriode) LOOP
        DBMS_OUTPUT.PUT_LINE('Facture ' || f.numFacture || ' Date : ' || f.dateFacture
        || ' Ancien index : ' || f.ancienIndexCompteur || ' Nouvel index : ' || f.nouvelIndexCompteur
        || ' Consommation : ' ||  f.consommationEnkWh|| 'kWh' || ' Montant : ' ||  f.montant
        || ' Limite paiement : ' ||  f.dateLimiteDePaiement || ' Statut : ' ||  f.Statut);

        IF f.Statut = 1 Then 
            paye := paye + 1;
        ELSE 
            nonpaye := nonpaye + 1;
        END IF;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Factuer Paye : ' || paye);
    DBMS_OUTPUT.PUT_LINE('Factuer Non Paye : ' || nonpaye);
END;
/


--3--

CREATE OR REPLACE TRIGGER F_stat
AFTER INSERT ON Paiement
BEGIN
    UPDATE Facture 
    SET Statut = 1
    WHERE numFacture = :NEW.numFacture;
END;
/

--4--

CREATE OR REPLACE TRIGGER montant_facteur
AFTER UPDATE ON Facture
FOR EACH ROW
DECLARE
    pmontant Number;
BEGIN 

    If consommationEnkWh > 0 And consommationEnkWh <= 100 Then
        pmontant := :NEW.consommationEnkWh * 2;
    ELSIF :NEW.consommationEnkWh > 101 AND :NEW.consommationEnkWh <= 200 Then
        pmontant := :NEW.consommationEnkWh * 3;
    ELSE   
        pmontant := :NEW.consommationEnkWh * 4;
    End If;

    UPDATE Facture
    SET montant = pmontant
    WHERE numFacture = :NEW.numFacture;

END;
/



--5--

CREATE OR REPLACE TRIGGER Major_montant
AFTER UPDATE OR INSERT ON Paiement
FOR EACH ROW 
DECLARE 
    pmontantmajor Number;
BEGIN 
    If :NEW.datePaiement > :NEW.dateLimiteDePaiement then
        pmontantmajor := :NEW.montant * 0.2;
    ELSE
        pmontantmajor := vmontant;
    END IF;

    :NEW.montantPaye := :NEW.pmontantmajor;
    
    UPDATE Facture 
    SET montant = pmontantmajor
    WHERE numFacture = :NEW.numFacture;
END;
/


