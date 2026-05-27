-- 1. CREAZIONE TABELLA ALUNNI
CREATE TABLE Alunni (
    numero_registro INT PRIMARY KEY,
    nome_alunno VARCHAR(100),
    cognome_alunno VARCHAR(100),
    media_alunno DECIMAL(4,2),
    Insufficienti VARCHAR(1) GENERATED ALWAYS AS (IF(media_alunno < 6, 'X', '-')),
    severita VARCHAR(10) GENERATED ALWAYS AS (IF(media_alunno < 5, 'Grave', IF(media_alunno < 6, 'Moderata', 'Nessuna')))
);

-- 2. INSERIMENTO DATI
INSERT INTO Alunni (numero_registro, nome_alunno, cognome_alunno, media_alunno)
VALUES 
(1, 'Luce', 'Zavalia', 3.2),
(2, 'Stefano', 'Cozzzzuulllla', 4.12),
(3, 'Eros', 'Soldati', 9.5),
(4, 'Alessia', 'Verdi', 4.8),
(5, 'Giulia', 'Rossi', 5.4),
(6, 'Marco', 'Bianchi', 7.9),
(7, 'Alan', 'Soldati', 1.7),
(8, 'Giovanni', 'Orogel', 8),
(9, 'Dante', 'Alighieri', 6);

-- 3. CREAZIONE DELLA VISTA INSUFFICIENZE
CREATE VIEW Insufficienze AS
SELECT 
    numero_registro,
    nome_alunno, 
    cognome_alunno, 
    severita
FROM Alunni
WHERE Insufficienti = 'X';


-- Verifica finale dei dati
-- SELECT * FROM Alunni;
-- SELECT * FROM Insufficienze;
-- https://www.db-fiddle.com/f/tQp2iVNTmAioVUpi4b38R6/5