create database bt3;

use bt3;

-- Bảng Khoa

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Age INT,
    Phone VARCHAR(20),
    Address VARCHAR(255),
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (Kết nối bệnh nhân và khoa)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

create or replace view  Department_Revenue_View  as
select d.Dept_name , count(i.Invoice_ID) total, sum(i.Amount) total_amount from Invoices i
join Departments d
on i.Dept_id= d.Dept_id
group by d.Dept_name;

select * from Department_Revenue_View;