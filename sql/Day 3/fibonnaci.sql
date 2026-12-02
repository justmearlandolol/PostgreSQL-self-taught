CREATE OR REPLACE FUNCTION generate_fibonacci(terms INT)
RETURNS TABLE(step INT, fib_number NUMERIC)
LANGUAGE SQL AS $$
    WITH RECURSIVE fibonacci (n, fib_n, next_fib_n) AS (
        SELECT 1, 0::NUMERIC, 1::NUMERIC
        UNION ALL
        SELECT n + 1, next_fib_n, fib_n + next_fib_n
        FROM fibonacci
        WHERE n < terms
    )
    SELECT n, fib_n FROM fibonacci;
$$;

-- Usage:
SELECT * FROM generate_fibonacci(10);
