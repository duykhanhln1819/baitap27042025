
CREATE DATABASE Book_Worm;
USE Book_Worm;

CREATE TABLE Writers (
    writer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE Book_Items (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,0) CHECK (price > 0),
    category VARCHAR(50),
    publish_year INT,
    stock INT DEFAULT 0,
    writer_id INT,
    FOREIGN KEY (writer_id) REFERENCES Writers(writer_id)
);

CREATE TABLE Clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120),
    email VARCHAR(120) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Writers (full_name, birth_year, nationality) VALUES
('Keigo Higashino', 1958, 'Japan'),
('Gillian Flynn', 1971, 'USA'),
('Tess Gerritsen', 1953, 'USA'),
('Higashino Rampo', 1894, 'Japan'),
('Nguyễn Ngọc Tư', 1976, 'Vietnam');

INSERT INTO Book_Items (book_name, price, category, publish_year, stock, writer_id) VALUES
('Phía sau nghi can X', 95000, 'Trinh thám', 2005, 10, 1),
('Cô gái mất tích', 180000, 'Trinh thám', 2012, 5, 2),
('Kẻ săn mồi', 130000, 'Trinh thám', 2004, 7, 3),
('Bóng tối sau lưng', 85000, 'Trinh thám', 1998, 3, 4),
('Cánh đồng bất tận', 60000, 'Văn học', 2005, 20, 5),
('Hung thủ vô hình', 210000, 'Trinh thám', 2018, 2, 1),
('Giấc mơ kỳ lạ', 75000, 'Tiểu thuyết', 2019, 6, 2);

INSERT INTO Clients (full_name, email) VALUES
('Lê Minh Khôi', 'khoi.dev@gmail.com'),
('Trần Gia Hân', 'han123@gmail.com'),
('Phạm Đức Long', 'longpro@yahoo.com'),
('Ngô Thanh Vy', 'vy.ngo@gmail.com'),
('Bùi Quốc An', 'anbui@icloud.com');

SELECT book_name, price, stock
FROM Book_Items
WHERE category = 'Trinh thám'
  AND price < 100000;

SELECT full_name, email
FROM Clients
WHERE email LIKE '%@gmail.com';

SELECT book_name, price
FROM Book_Items
ORDER BY price DESC
LIMIT 3;

SELECT book_name, price, publish_year
FROM Book_Items
WHERE publish_year < 2020;

UPDATE Book_Items
SET price = ROUND(price * 0.9)
WHERE publish_year < 2020;

SELECT book_name, price
FROM Book_Items
WHERE publish_year < 2020;