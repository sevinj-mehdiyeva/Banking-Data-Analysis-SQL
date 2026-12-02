-- 1. Bütün kart məlumatlarına baxaq
SELECT *
FROM cards;

-- 2. Bütün müştəri məlumatlarına baxaq
SELECT *
FROM customers;

-- 3. Bütün əməliyyat məlumatlarına baxaq
SELECT *
FROM transactions;

-- 4. Şəhər məlumatı NULL olan müştərilər
SELECT *
FROM customers
WHERE city IS NULL;

-- 5. Cədvəllər üzrə məlumatların sayını yoxlayaq
SELECT 'CUSTOMERS' AS table_name, COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'CARDS', COUNT(*)
FROM cards

UNION ALL

SELECT 'TRANSACTIONS', COUNT(*)
FROM transactions;

-- 6. Bakı şəhərində yaşayan müştəriləri göstərək
SELECT *
FROM customers
WHERE city = 'Baku';

-- 7. VIP müştəriləri müəyyən edək
SELECT
    customer_id,
    full_name,
    city
FROM customers
WHERE segment = 'VIP';

-- 8. Kredit kartlarını göstərək
SELECT *
FROM cards
WHERE card_type = 'Credit';

-- 9. Aktiv kartları göstərək
SELECT *
FROM cards
WHERE status = 'Active';

-- 10. 500 AZN-dən yüksək məbləğli əməliyyatları tapaq
SELECT
    txn_id,
    card_id,
    amount,
    merchant_category
FROM transactions
WHERE amount > 500
ORDER BY amount DESC;

-- 11. Təsdiqlənmiş əməliyyatları göstərək
SELECT *
FROM transactions
WHERE status = 'Approved';

-- 12. Online kanalı ilə aparılmış əməliyyatları göstərək
SELECT *
FROM transactions
WHERE channel = 'Online';

-- 13. Əməliyyat məbləğlərinin minimum, maksimum və orta göstəricisini hesablayaq
SELECT
    MIN(amount) AS min_amount,
    MAX(amount) AS max_amount,
    AVG(amount) AS average_amount
FROM transactions;
