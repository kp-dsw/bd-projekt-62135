-- Zadanie 1
SELECT *
FROM user u
WHERE EXISTS (
    SELECT 1
    FROM `order` o
    WHERE o.ord_usr_id = u.usr_id
);

-- Zadanie 2
SELECT *
FROM user u
WHERE NOT EXISTS (
    SELECT 1
    FROM `order` o
    WHERE o.ord_usr_id = u.usr_id
);

-- Zadanie 3
SELECT ori_ord_id, SUM(ori_qty * ori_price) AS wartosc
FROM order_drug
GROUP BY ori_ord_id
HAVING SUM(ori_qty * ori_price) > (
    SELECT AVG(wartosc)
    FROM (
        SELECT SUM(ori_qty * ori_price) AS wartosc
        FROM order_drug
        GROUP BY ori_ord_id
    ) AS sub
);

-- Zadanie 4
SELECT d.drg_id, d.drg_name, od.ori_price, (SELECT AVG(ori_price) FROM order_drug) AS srednia_cena
FROM drug d
JOIN order_drug od ON d.drg_id = od.ori_drg_id
WHERE od.ori_price > (
    SELECT AVG(ori_price)
    FROM order_drug
);

-- Zadanie 5
SELECT ori_ord_id, SUM(ori_qty * ori_price) AS wartosc,
    CASE
        WHEN SUM(ori_qty * ori_price) > 100 THEN 'DUŻE'
        ELSE 'MAŁE'
    END AS rozmiar
FROM order_drug
GROUP BY ori_ord_id;

-- Zadanie 6
SELECT DISTINCT u.usr_id, u.usr_name, u.usr_surname
FROM user u
WHERE u.usr_id IN (
    SELECT o.ord_usr_id
    FROM `order` o
    JOIN order_drug od ON o.ord_id = od.ori_ord_id
    GROUP BY o.ord_id, o.ord_usr_id
    HAVING COUNT(DISTINCT od.ori_drg_id) > 1
);
