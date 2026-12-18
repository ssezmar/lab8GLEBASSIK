-- Только для локальной лабораторной работы. Существующие аккаунты не меняем.
USE `my_shop+edit+session`;
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO users (username, email, password_hash, role)
SELECT 'admin', 'admin@example.test', '$2y$12$czQBXmSGwDTfWoRC5xw7c.HeATJfEQh/7bORJXpEvF9yaq1LoGTcW', 'admin'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'admin' OR email = 'admin@example.test');

INSERT INTO customers (name, email)
SELECT 'Иван', 'user1@example.test'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'user1' OR email = 'user1@example.test');

-- Связываем аккаунт только с покупателем, созданным предыдущим запросом.
INSERT INTO users (username, email, password_hash, role, customer_id)
SELECT 'user1', 'user1@example.test', '$2y$12$VW4xvChggQFM8kjzTeBONeIyxY6I882z/keoHGNFUfq6jaLu7FCL6', 'user', LAST_INSERT_ID()
WHERE ROW_COUNT() = 1;

COMMIT;
