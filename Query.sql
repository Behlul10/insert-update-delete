-- 1) Add a new supplier.
INSERT INTO suppliers (CompanyName)
VALUES ('Wayne Enterprises');

select *
from suppliers;
-- describe suppliers;


-- 2) Add a new product provided by that supplier
-- describe products;

INSERT INTO products (ProductName, UnitPrice, UnitsInStock, SupplierID)
VALUES ('bat-boat', 1000, 1, (SELECT SupplierID FROM suppliers where suppliers.CompanyName = 'Wayne Enterprises'));

-- Select *
-- from products;

-- 3) List all products and their suppliers.
SELECT suppliers.CompanyName, products.productName
from suppliers
         join products on suppliers.SupplierID = products.SupplierID;


-- 4) Raise the price of your new product by 15%.
UPDATE products SET UnitPrice = (UnitPrice + (UnitPrice * 0.15)) WHERE ProductName = 'bat-boat';

-- 5) List the products and prices of all products from that supplier.
SELECT ProductName, UnitPrice
from products
WHERE SupplierID = (SELECT SupplierID from suppliers WHERE CompanyName = 'Wayne Enterprises');

-- 6) Delete the new product.
DELETE
FROM products
where ProductName = 'bat-boat';

-- 7) Delete the new supplier.
DELETE
FROM suppliers
WHERE CompanyName = 'Wayne Enterprises';

-- 8) List all products.
SELECT *
FROM products;

-- 9) List all suppliers.
SELECT *
FROM suppliers;