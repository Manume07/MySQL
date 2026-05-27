CREATE TABLE Azienda (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    Prezzo DECIMAL(10,2),
    Sede VARCHAR(100),
    Numero_settore INT
);

INSERT INTO Azienda (id, nome, Prezzo, Sede, Numero_settore)
VALUES
(1, 'Technogym', 100.00, 'Milano', 5),
(2, 'Mareco-Luci', 200.00, 'Verona', 10),
(3, 'ITT Pascal', 150.00, 'Roma', 8),
(4, 'Gucci', 300.00, 'Torino', 12),
(5, 'Adidas', 250.00, 'Grecia', 7),
(6, 'Nike', 220.00, 'Spagna', 9),
(7, 'Puma', 180.00, 'Francia', 6),
(8, 'Reebok', 160.00, 'Inghilterra', 4),
(9, 'Under Armour', 190.00, 'USA', 11),
(10, 'New Balance', 170.00, 'Germania', 3);

CREATE VIEW Prezzi_Alti AS
SELECT 
    id,
    nome,
    Prezzo,
    Sede,
    Numero_settore
FROM Azienda
ORDER BY Prezzo DESC;

-- Verifica finale dei dati
-- SELECT * FROM Azienda;
-- SELECT * FROM Prezzi_Alti;