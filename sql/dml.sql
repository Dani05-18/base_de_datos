
USE bd_daniela_zapata_esthercita;

-- ---------------------------------------------------------------------
-- INSERTION: register a new client with an associated order
-- ---------------------------------------------------------------------
START TRANSACTION;

INSERT INTO eco_clients (client_name) VALUES ('NovaFresh');
SET @new_client_id = LAST_INSERT_ID();

INSERT INTO eco_orders (order_id, client_id, center_id, city_id, order_date)
VALUES ('O1021', @new_client_id, 1, 1, CURDATE());

INSERT INTO eco_order_details (order_id, product_id, quantity, unit_price)
VALUES ('O1021', 1, 8, 2.50);

COMMIT;

-- ---------------------------------------------------------------------
-- UPDATE: modify the information of a distribution center
-- ---------------------------------------------------------------------
UPDATE eco_distribution_centers
SET center_name = 'North Distribution Center - Zone A'
WHERE center_id = 1;

-- ---------------------------------------------------------------------
-- DELETE: remove a product that has NO orders associated
-- (the FK on eco_order_details protects products that DO have orders,
--  so this DELETE will fail safely if the product is referenced)
-- ---------------------------------------------------------------------
-- Example: safe delete of a product with zero related order_details
-- (MySQL doesn't allow LIMIT on a multi-table DELETE, so the target
--  row is selected first via a derived subquery)
DELETE FROM eco_products
WHERE product_id = (
    SELECT product_id FROM (
        SELECT p.product_id
        FROM eco_products p
        LEFT JOIN eco_order_details d ON d.product_id = p.product_id
        WHERE d.detail_id IS NULL
        LIMIT 1
    ) AS t
);

-- If you try to delete a product that DOES have orders, MySQL raises
-- a foreign key violation, e.g.:
-- DELETE FROM eco_products WHERE product_id = 1;
-- ERROR 1451 (23000): Cannot delete or update a parent row: a foreign
-- key constraint fails (`bd_milton_escamilla_clan`.`eco_order_details`,
-- CONSTRAINT `fk_details_product` FOREIGN KEY (`product_id`)
-- REFERENCES `eco_products` (`product_id`))
