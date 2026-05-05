CREATE DATABASE btvn3_session10;
USE btvn3_session10;

-- Bảng Khoa
CREATE TABLE Departments (
	Dept_ID INT PRIMARY KEY,
	Dept_Name VARCHAR(100)
);
-- Bảng bênh nhân
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);
-- Bằng Hóa đơn (Kết nổi bệnh nhân và khoa)
CREATE TABLE Invoices (
	Invoice_ID INT PRIMARY KEY,
	Patient_ID INT,
	Dept_ID INT,
	Amount DECIMAL(10, 2)
);
-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES 
	(1, 'Nội'), 
	(2, 'Ngoại');
    
INSERT INTO Patients VALUES
(1, 'Minh Thu'),
(2, 'Hong Van'),
(3, 'Cao Cuong');

INSERT INTO Invoices VALUES 
	(101, 1, 1, 500.00), 
	(102, 2, 1, 300.00), 
    (103, 3, 2, 1000.00);
    
-- 2. Tạo View báo cáo tài chính
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

-- 3. Kiểm thử SELECT (báo cáo)
SELECT * FROM Department_Revenue_View;

-- Test UPDATE (bắt buộc bị lỗi)
UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Nội';

/*Kết quả: ERROR (View không cho update)*/