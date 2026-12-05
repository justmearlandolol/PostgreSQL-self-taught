
CREATE TABLE IF NOT EXISTS members (
    member_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    stock INT NOT NULL DEFAULT 1 CHECK (stock >= 0)
);

CREATE TABLE IF NOT EXISTS loans (
    loan_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL REFERENCES members(member_id),
    book_id INT NOT NULL REFERENCES books(book_id),
    loan_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    return_date DATE,
    CHECK (due_date >= loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);
INSERT INTO members (name, email, joined_at) VALUES
('Jeffrey Epstein', 'Epstein@mail.com', CURRENT_DATE - 90),
('Patrick janes', 'PatrickJanes@mail.com', CURRENT_DATE - 60),
('Kali uchis', 'uchis@mail.com', CURRENT_DATE - 30);

INSERT INTO books (title, author, isbn, stock) VALUES
('Laskar Pelangi', 'Andrea Hirata', '9789793062792', 2),
('Bumi Manusia', 'Pramoedya Ananta Toer', '9789799731234', 2),
('Cantik Itu Luka', 'Eka Kurniawan', '9786020312583', 0),
('Mr robot', 'NBCUniversal', '9789792248616', 2);
INSERT INTO loans (member_id, book_id, loan_date, due_date, return_date) VALUES
(1, 1, CURRENT_DATE - 14, CURRENT_DATE - 7, NULL),
(2, 2, CURRENT_DATE - 10, CURRENT_DATE - 3, CURRENT_DATE - 5),
(1, 3, CURRENT_DATE - 2, CURRENT_DATE + 5, NULL),
(3, 1, CURRENT_DATE - 20, CURRENT_DATE - 13, CURRENT_DATE - 15);

-- query examples memakai Semua peminjaman
SELECT m.name, b.title, l.loan_date, l.due_date, l.return_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
ORDER BY l.loan_date;