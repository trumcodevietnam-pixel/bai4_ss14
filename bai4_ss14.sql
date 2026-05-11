CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa


-- Phần B: Thiết kế & Triển khai
/*
Thiết kế luồng xử lý (Workflow)
	1.Bắt đầu: Nhận tham số vào.

	2.Kiểm tra dữ liệu đầu vào: Nếu p_amount <= 0, báo lỗi ngay.

	3.Khởi tạo Giao dịch: Gọi START TRANSACTION.

	4.Truy xuất số dư và trạng thái ví: Lấy balance và status của bệnh nhân từ bảng Wallets.

	5.Đối chiếu logic:

		- Nếu ví không tồn tại hoặc status != 'Active': Thực hiện ROLLBACK, trả về thông báo "Ví điện tử không hoạt động hoặc không hợp lệ".

		- Nếu balance < p_amount: Thực hiện ROLLBACK, trả về thông báo "Số dư không đủ".

		- Nếu hợp lệ: Đi tiếp bước 6.

	6.Cập nhật dữ liệu:	

		- Trừ tiền trong bảng Wallets.

		- Trừ nợ trong bảng Patient_Invoices.

	7.Xác nhận/Hoàn tác:

		- Nếu mọi lệnh UPDATE thành công: COMMIT và báo "Thanh toán thành công".

		- Nếu có lỗi phát sinh bất ngờ: ROLLBACK và báo lỗi hệ thống.
*/

-- Triển khai Code

DELIMITER //

CREATE PROCEDURE OneTouchPayment(
    IN p_patient_id INT,
    IN p_amount DECIMAL(18,2),
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_current_balance DECIMAL(18,2);
    DECLARE v_wallet_status VARCHAR(20);
    
    -- Bộ phanh khẩn cấp: Rollback nếu có lỗi hệ thống bất ngờ
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SET p_message = 'Lỗi hệ thống: Giao dịch không thể hoàn tất.';
    END;

    -- 1. Kiểm tra số tiền hợp lệ
    IF p_amount <= 0 THEN
        SET p_message = 'Lỗi: Số tiền thanh toán phải lớn hơn 0.';
    ELSE
        -- 2. Bắt đầu Transaction
        START TRANSACTION;

        -- 3. Kiểm tra số dư và trạng thái ví
        SELECT balance, status INTO v_current_balance, v_wallet_status FROM Wallets 
        WHERE patient_id = p_patient_id;

        IF v_wallet_status IS NULL OR v_wallet_status <> 'Active' THEN
            -- Ví không hợp lệ hoặc bị khoá: Hoàn tác
            ROLLBACK;
            SET p_message = 'Lỗi: Ví điện tử không hoạt động hoặc đã bị khoá.';
        ELSEIF v_current_balance < p_amount THEN
            -- Không đủ tiền: Hoàn tác
            ROLLBACK;
            SET p_message = 'Lỗi: Số dư ví không đủ để thực hiện thanh toán.';
        ELSE
            -- 4. Thực hiện cập nhật
            -- Trừ tiền ví
            UPDATE Wallets 
            SET balance = balance - p_amount 
            WHERE patient_id = p_patient_id;

            -- Giảm trừ công nợ
            UPDATE Patient_Invoices 
            SET total_due = total_due - p_amount 
            WHERE patient_id = p_patient_id;

            -- 5. Xác nhận thành công
            COMMIT;
            SET p_message = 'Thành công: Đã thanh toán viện phí một chạm.';
        END IF;
    END IF;
END //

DELIMITER ;

-- Nghiệm thu

-- Khai báo biến nhận thông báo
SET @status = '';

-- (1) Kiểm thử Giao dịch hợp lệ: Thanh toán 100k cho BN 1 (đang có 500k)
CALL OneTouchPayment(1, 100000.00, @status);
SELECT @status AS 'Kich_Ban_1'; 

-- (2) Kiểm thử Chặn lỗi số dư: Thanh toán 600k cho BN 1 (vượt quá 400k còn lại)
CALL OneTouchPayment(1, 600000.00, @status);
SELECT @status AS 'Kich_Ban_2';

-- (3) Kiểm thử Bẫy lỗi dữ liệu: Truyền số tiền âm -50k
-- (3) Kiểm thử Bẫy lỗi dữ liệu: Truyền số tiền âm -50k
CALL OneTouchPayment(1, -50000.00, @status);
SELECT @status AS 'Kich_Ban_3';

-- (4) Kiểm thử Ví bị khóa / Inactive: Bệnh nhân 3 có ví Inactive
CALL OneTouchPayment(3, 50000.00, @status);
SELECT @status AS 'Kich_Ban_4';