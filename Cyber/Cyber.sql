-- 1. CREAZIONE DELLA TABELLA SISTEMI
-- Rappresenta i server dell'azienda
CREATE TABLE Sistemi (
    id_sistema INT PRIMARY KEY,
    nome_host VARCHAR(50),
    indirizzo_ip VARCHAR(15),
    stato_sicurezza VARCHAR(20) 
);

-- 2. INSERIMENTO DATI INIZIALI
INSERT INTO Sistemi (id_sistema, nome_host, indirizzo_ip, stato_sicurezza)
VALUES 
(1, 'WebSrv-01', '192.168.1.10', 'Sicuro'),
(2, 'DB-Main', '10.0.0.5', 'Sicuro'),
(3, 'Backup-Unit', '172.16.0.100', 'Sicuro');

-- 3. MODIFICA DELLA STRUTTURA (Comando MODIFY / ALTER)

ALTER TABLE Sistemi 
MODIFY COLUMN nome_host VARCHAR(100),
MODIFY COLUMN stato_sicurezza VARCHAR(50);

-- 4. CREAZIONE TABELLA INCIDENTI
-- Registra i log degli attacchi 
CREATE TABLE Incidenti (
    id_incidente INT PRIMARY KEY AUTO_INCREMENT,
    id_sistema_colpito INT,
    tipo_attacco VARCHAR(50),
    data_rilevazione DATETIME,
    severita INT -- Da 1 a 10
);

-- 5. INSERIMENTO DI UN INCIDENTE
INSERT INTO Incidenti (id_sistema_colpito, tipo_attacco, data_rilevazione, severita)
VALUES (1, 'Brute Force SSH', NOW(), 7);

-- 6. AGGIORNAMENTO DATI (UPDATE)
UPDATE Sistemi 
SET stato_sicurezza = 'Sotto Attacco - Investigazione in corso' 
WHERE id_sistema = 1;


-- SELECT * FROM Sistemi;
-- SELECT * FROM Incidenti;

-- https://www.db-fiddle.com/f/tQp2iVNTmAioVUpi4b38R6/1