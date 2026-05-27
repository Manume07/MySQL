-- 1. CREAZIONE DELLA TABELLA ALUNNI
CREATE TABLE Alunni (
    numero_registro INT PRIMARY KEY,
    nome_alunno VARCHAR(50),
    cognome_alunno VARCHAR(50),
    media_alunno VARCHAR(20), 
    Insufficienti VARCHAR(1)
);

-- 2. INSERIMENTO DATI INIZIALI
INSERT INTO Alunni (numero_registro, nome_alunno, cognome_alunno, media_alunno, Insufficienti)
VALUES 
(1, 'Luce', 'Zavalia', '3.2', '-'),
(2, 'Stefano', 'Cozzzzuulllla', '4.12', '-'),
(3, 'Eros', 'Soldati', '9.5', '-');


-- 3. MODIFICA DELLA STRUTTURA (Comando MODIFY / ALTER)
ALTER TABLE Alunni
MODIFY COLUMN nome_alunno VARCHAR(100),
MODIFY COLUMN cognome_alunno VARCHAR(100);

-- 4. CREAZIONE TABELLA INCIDENTI
CREATE TABLE Insufficienze (
    numero_registro INT PRIMARY KEY AUTO_INCREMENT,
    nome_alunno VARCHAR(100),
    cognome_alunno VARCHAR(100),
    severita VARCHAR(20) 
);

-- 5. INSERIMENTO DI UN INCIDENTE
INSERT INTO Insufficienze (numero_registro, nome_alunno, cognome_alunno, severita)
VALUES 
(1, 'Luce', 'Zavalia', 'Gravissimo'),
(2, 'Stefano', 'Cozzzzuulllla', 'Grave');

-- 6. AGGIORNAMENTO DATI (UPDATE)
UPDATE Alunni
SET Insufficienti = 'X' 
WHERE numero_registro = 1;

UPDATE Alunni
SET Insufficienti = 'X' 
WHERE numero_registro = 2;

-- SELECT * FROM Alunni;
-- SELECT * FROM Insufficienze;

 