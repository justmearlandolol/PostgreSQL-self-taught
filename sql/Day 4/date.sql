--- DAY 4 POSTGRESQL BEGINNER PROJECT

CREATE Table book_loans (
    loan_id INT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE
);

INSERT INTO book_loans (loan_id, book_id, user_id, loan_date, return_date) VALUES
(1, 101, 201, '2026-10-01', '2026-10-12'),
(2, 102, 202, '2026-10-05', '2026-10-24'),
(3, 103, 203, '2026-11-02', '2026-11-16'),
(4, 104, 204, '2026-11-10', NULL),
(5, 105, 205, '2026-11-18', '2026-11-29');

SELECT * FROM book_loans
WHERE loan_date >= '2026-10-01' AND loan_date <= '2026-10-31';

--- >= stands for "greater than or equal to" 
--- <= stands for "less than or equal to". 
