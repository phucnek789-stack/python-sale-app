SET SQL_SAFE_UPDATES = 0;
DELETE FROM saledb.category;
ALTER TABLE saledb.category AUTO_INCREMENT = 1;
SELECT * FROM saledb.category;

SET SQL_SAFE_UPDATES = 0;
UPDATE saledb.product
SET category_id = (SELECT id FROM saledb.category WHERE name = 'Mobile')
WHERE id IN (22, 25);

SELECT p.id, p.name, c.name AS category
FROM saledb.product p JOIN saledb.category c ON p.category_id = c.id
ORDER BY p.id;

UPDATE saledb.product SET price = 5990000 WHERE id = 32;
UPDATE saledb.product SET price = 4290000 WHERE id = 33;