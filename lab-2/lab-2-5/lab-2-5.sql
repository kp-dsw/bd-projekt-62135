-- Zadanie 5
SELECT ori_ord_id, SUM(ori_qty * ori_price) AS laczna_wartosc
FROM order_drug
GROUP BY ori_ord_id;
