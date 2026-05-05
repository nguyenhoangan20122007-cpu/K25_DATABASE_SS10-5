DROP VIEW IF EXISTS National_Record_View;
DROP TABLE IF EXISTS Records_North;
DROP TABLE IF EXISTS Records_South;

CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

CREATE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'South' AS Branch_Name
FROM Records_South;

SELECT * FROM National_Record_View;

-- Phân tích: Sử dụng UNION ALL sẽ gộp kết quả của 2 bảng và giữ lại toàn bộ dữ liệu. 
-- Bệnh nhân trùng mã Record_ID = 1 ở cả 2 chi nhánh vẫn hiển thị 2 dòng độc lập, không bị mất dữ liệu.