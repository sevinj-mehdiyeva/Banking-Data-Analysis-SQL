-- 1. Hər müştərinin adı, şəhəri və kart sayı
SELECT
    c.customer_id,
    c.full_name,
    c.city,
    COUNT(ca.card_id) AS total_cards
FROM customers c
LEFT JOIN cards ca
    ON c.customer_id = ca.customer_id
GROUP BY
    c.customer_id,
    c.full_name,
    c.city
ORDER BY total_cards DESC;


-- 2. Heç bir kartı olmayan müştəriləri tapaq
SELECT
    c.customer_id,
    c.full_name,
    c.city
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM cards ca
    WHERE ca.customer_id = c.customer_id
);


-- 3. Hər müştərinin ümumi əməliyyat sayını hesablayaq
SELECT
    c.customer_id,
    c.full_name,
    COUNT(t.txn_id) AS total_transactions
FROM customers c
LEFT JOIN cards ca
    ON c.customer_id = ca.customer_id
LEFT JOIN transactions t
    ON ca.card_id = t.card_id
GROUP BY
    c.customer_id,
    c.full_name
ORDER BY total_transactions DESC;


-- 4. Hər müştərinin ümumi xərclərini hesablayaq
-- Yalnız təsdiqlənmiş əməliyyatlar nəzərə alınır
SELECT
    c.customer_id,
    c.full_name,
    NVL(SUM(
        CASE
            WHEN t.status = 'Approved' THEN t.amount
            ELSE 0
        END
    ), 0) AS total_spending
FROM customers c
LEFT JOIN cards ca
    ON c.customer_id = ca.customer_id
LEFT JOIN transactions t
    ON ca.card_id = t.card_id
GROUP BY
    c.customer_id,
    c.full_name
ORDER BY total_spending DESC;


-- 5. Ən çox əməliyyat həyata keçirən
-- ilk 3 müştərini müəyyən edək
SELECT *
FROM (
    SELECT
        c.customer_id,
        c.full_name,
        COUNT(t.txn_id) AS total_transactions
    FROM customers c
    LEFT JOIN cards ca
        ON c.customer_id = ca.customer_id
    LEFT JOIN transactions t
        ON ca.card_id = t.card_id
    GROUP BY
        c.customer_id,
        c.full_name
    ORDER BY total_transactions DESC
)
WHERE ROWNUM <= 3;


-- 6. Müştəriləri şəhərlərə görə qruplaşdıraq
SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;


-- 7. Müştəri seqmentləri üzrə bölgünü aparaq
SELECT
    segment,
    COUNT(*) AS total_customers
FROM customers
GROUP BY segment
ORDER BY total_customers DESC;


-- 8. Hər müştərinin adı, kart sayı
-- və ümumi əməliyyat sayı
SELECT
    c.customer_id,
    c.full_name,
    COUNT(DISTINCT ca.card_id) AS total_cards,
    COUNT(t.txn_id) AS total_transactions
FROM customers c
LEFT JOIN cards ca
    ON c.customer_id = ca.customer_id
LEFT JOIN transactions t
    ON ca.card_id = t.card_id
GROUP BY
    c.customer_id,
    c.full_name
ORDER BY total_transactions DESC;
