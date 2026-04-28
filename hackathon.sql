CREATE DATABASE Gym_manager;
USE Gym_manager;

CREATE TABLE Members (
	member_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Trainers (
	trainer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE Classes (
	class_id VARCHAR(5) PRIMARY KEY NOT NULL,
    class_name VARCHAR(100) NOT NULL UNIQUE,
    trainer_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id),
    schedule_time DATETIME NOT NULL,
    max_capacity INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL
);

CREATE TABLE Enrollments (
	enrollment_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    class_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (class_id) REFERENCES Classes(class_id),
    member_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    status ENUM('Confirmed','Pending','Canceled') NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE(class_id,member_id)
);

INSERT INTO Members (member_id,full_name,email,phone,membership_type,join_date)
VALUES 
('M01','Nguyễn Văn An','an.nguyen@gmail.com','0912345678','Premium','2025-01-15'),
('M02','Trần Thị Bình','binh.tran@gmail.com','0987654321','VIP','2025-02-20'),
('M03','Lê Hoàng Cường','cuong.le@gmail.com','0978123456','Basic','2025-03-10'),
('M04','Phạm Minh Dũng','dung.pham@gmail.com','0909876543','Premium','2025-04-05');

INSERT INTO Trainers  (trainer_id,full_name,specialty,experience,salary)
VALUES
('T01','Coach Alex','Strength Training',8,25000000),
('T02','Huấn luyện viên Lan','Yoga & Pilates',6,18000000),
('T03','Coach Minh','Functional Fitness',10,30000000);

INSERT INTO Classes (class_id,class_name,trainer_id,schedule_time,max_capacity,fee)
VALUES 
('C01','Morning Strength','T01','2025-11-10 06:30:00',20,150000),
('C02','Yoga Flow','T02','2025-11-10 17:30:00',15,120000),
('C03','HIIT Burn','T03','2025-11-11 18:00:00',18,180000),
('C04','Power Lifting','T01','2025-11-12 07:00:00',12,200000);

INSERT INTO Enrollments  (class_id,member_id,status,enroll_date)
VALUES 
('C01','M01','Confirmed','2025-11-01'),
('C02','M02','Confirmed','2025-11-02'),
('C01','M03','Canceled','2025-11-03'),
('C04','M01','Confirmed','2025-11-05'),
('C03','M04','Pending','2025-11-06');

SELECT * FROM Members ;
SELECT * FROM Trainers ;
SELECT * FROM Classes ;
SELECT * FROM Enrollments ;

UPDATE Classes 
SET fee = fee * 1.2
WHERE class_id = 'C03';

UPDATE Members
SET membership_type = 'VIP Elite'
WHERE member_id = 'M02';

DELETE FROM Enrollments
WHERE status = 'Canceled';

ALTER TABLE Classes
CHANGE fee fee DECIMAL(10,2) NOT NULL CHECK(fee >= 0);

ALTER TABLE Enrollments
CHANGE status status ENUM('Confirmed','Pending','Canceled') DEFAULT('Pending');

ALTER TABLE Members
ADD COLUMN gender VARCHAR(10) ;

SELECT *
FROM Classes
WHERE (class_name LIKE '%Strength%') OR (class_name LIKE '%Fitness%' );

SELECT  full_name, email
FROM Members
WHERE full_name LIKE '%n%';

SELECT class_id, class_name, schedule_time
FROM Classes
ORDER BY schedule_time ASC;

SELECT *
FROM Classes
ORDER BY fee ASC
LIMIT 3;

SELECT class_name, specialty
FROM Classes C
JOIN Trainers T ON C.trainer_id = T.trainer_id
LIMIT 2 OFFSET 2;

UPDATE Classes 
SET fee = fee * 0.95
WHERE TIME(schedule_time) < '12:00:00';

SELECT UCASE(full_name)
FROM Members;

DELETE FROM Classes
WHERE fee = 0;