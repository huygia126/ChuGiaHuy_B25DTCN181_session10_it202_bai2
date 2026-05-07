CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    age INT,
    address VARCHAR(255)
);
DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    
    WHILE i <= 500000 DO
        INSERT INTO Patients (full_name, phone, age, address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i,7,'0')),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;
CALL SeedPatients();

EXPLAIN SELECT * 
FROM Patients 
WHERE phone = '0900001000';

CREATE INDEX idx_phone ON Patients(phone);

EXPLAIN SELECT * 
FROM Patients 
WHERE phone = '0900001000';

DROP INDEX idx_phone ON Patients;

-- insert 1000 dòng
INSERT INTO Patients (full_name, phone, age, address)
SELECT 
    CONCAT('New Patient ', t.n),
    CONCAT('091', LPAD(t.n,7,'0')),
    FLOOR(RAND()*100),
    'Ha Noi'
FROM (
    SELECT @row := @row + 1 AS n
    FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) a,
         (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3) b,
         (SELECT @row := 0) r
    LIMIT 1000
) t;
CREATE INDEX idx_phone ON Patients(phone);
