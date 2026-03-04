/* NIVEL 1 — Fundamentos */
SELECT * FROM users;
SELECT first_name, last_name, email FROM users;
SELECT * FROM users WHERE role = 'admin';
SELECT * FROM users WHERE document_type = 'CC';
SELECT *, EXTRACT(YEAR FROM AGE(birth_date)) AS age FROM users WHERE EXTRACT(YEAR FROM AGE(birth_date)) > 18;
SELECT * FROM users WHERE income > 5000000;
SELECT * FROM users WHERE first_name ILIKE 'A%'; -- ILIKE no distingue mayúsculas en Postgres
SELECT * FROM users WHERE company IS NULL;

/* NIVEL 2 — Combinación de condiciones */
SELECT * FROM users WHERE EXTRACT(YEAR FROM AGE(birth_date)) > 25 AND role = 'employee';
SELECT * FROM users WHERE document_type = 'CC' AND status = 'active';
SELECT * FROM users WHERE EXTRACT(YEAR FROM AGE(birth_date)) >= 18 AND company IS NULL;
SELECT * FROM users WHERE company IS NOT NULL AND income > 3000000;
SELECT * FROM users WHERE marital_status = 'married' AND children_count >= 1;
SELECT * FROM users WHERE EXTRACT(YEAR FROM AGE(birth_date)) BETWEEN 30 AND 40;
SELECT * FROM users WHERE role = 'admin' AND is_verified = TRUE AND EXTRACT(YEAR FROM AGE(birth_date)) > 25;

/* NIVEL 3 — Agregaciones */
SELECT role, COUNT(*) FROM users GROUP BY role;
SELECT document_type, COUNT(*) FROM users GROUP BY document_type;
SELECT COUNT(*) FROM users WHERE company IS NULL;
SELECT AVG(income) FROM users;
SELECT role, AVG(income) FROM users GROUP BY role;

/* NIVEL 4 — Pensamiento analítico */
SELECT profession, COUNT(*) FROM users GROUP BY profession HAVING COUNT(*) > 10;
SELECT city, COUNT(*) as total FROM users GROUP BY city ORDER BY total DESC LIMIT 1;
SELECT 
    COUNT(*) FILTER (WHERE EXTRACT(YEAR FROM AGE(birth_date)) < 18) as minors,
    COUNT(*) FILTER (WHERE EXTRACT(YEAR FROM AGE(birth_date)) >= 18) as adults
FROM users; -- Sintaxis FILTER avanzada de Postgres
SELECT city, AVG(income) as avg_income FROM users GROUP BY city ORDER BY avg_income DESC;
SELECT first_name, last_name, income FROM users ORDER BY income DESC LIMIT 5;

/* NIVEL 5 — Nivel Ingeniero */
SELECT 
    CASE 
        WHEN EXTRACT(YEAR FROM AGE(birth_date)) < 18 THEN 'Menor'
        WHEN EXTRACT(YEAR FROM AGE(birth_date)) BETWEEN 18 AND 60 THEN 'Adulto'
        ELSE 'Adulto mayor'
    END AS classification,
    COUNT(*) as total
FROM users
GROUP BY classification;

SELECT first_name, city, income, RANK() OVER(PARTITION BY city ORDER BY income DESC) as income_rank FROM users;
SELECT profession, AVG(income) as avg_inc FROM users GROUP BY profession ORDER BY avg_inc DESC LIMIT 1;
SELECT first_name, income FROM users WHERE income > (SELECT AVG(income) FROM users);

-- Para PostgreSQL --