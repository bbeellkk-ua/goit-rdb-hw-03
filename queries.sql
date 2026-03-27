-- 1. Напишіть SQL команду, за допомогою якої можна:
-- вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products;
SELECT * FROM products;
-- вибрати тільки стовпчики name, phone з таблиці shippers
SELECT name, phone FROM shippers;

-- 2. Напишіть SQL команду, за допомогою якої можна знайти середнє, максимальне та мінімальне значення стовпчика price таблички products
SELECT AVG(price) AS avg, MIN(price) AS min, MAX(price) as max from products;

-- 3. Напишіть SQL команду, за допомогою якої можна обрати унікальні значення колонок category_id та price таблиці products.
-- Оберіть порядок виведення на екран за спаданням значення price та виберіть тільки 10 рядків.
SELECT DISTINCT category_id, price FROM products ORDER BY price DESC LIMIT 10;

-- 4. Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків), які знаходиться в цінових межах від 20 до 100
SELECT COUNT(*) as count FROM products WHERE price > 20 AND price < 100;

-- 5. Напишіть SQL команду, за допомогою якої можна знайти кількість продуктів (рядків) та середню ціну (price) у кожного постачальника (supplier_id)
SELECT COUNT(*) as count, AVG(price) as avg FROM products GROUP BY supplier_id;