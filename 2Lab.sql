-- 1. Выбрать всех читателей, родившихся в 1990 году и проживающих на Шипиловской улице.
SELECT *
FROM Readers
WHERE EXTRACT(YEAR FROM birth_date) = 1990
  AND address ILIKE '%Шипиловская%';

-- 2. Выбрать телефонные номера всех читателей, фамилии которых начинаются на «А», «Б» или «В».
SELECT last_name, first_name, phone
FROM Readers
WHERE LEFT(last_name, 1) IN ('А', 'Б', 'В');

-- 3. Создать таблицу, содержащую данные 1 запроса, при условии, что эти читатели не пользовались абонементом.
SELECT r.*
INTO Readers_no_subscription
FROM Readers r
LEFT JOIN Subscription s ON r.reader_id = s.reader_id
WHERE EXTRACT(YEAR FROM r.birth_date) = 1990
  AND r.address ILIKE '%Шипиловская%'
  AND s.subscription_id IS NULL;

-- 4. Добавить в созданную таблицу читателей, у которых нет телефона.
INSERT INTO Readers_no_subscription
SELECT *
FROM Readers
WHERE phone IS NULL OR TRIM(phone) = '';

-- 5. В созданной таблице для всех читателей, проживающих на Домодедовской улице, изменить адрес на Борисовский проезд.
UPDATE Readers_no_subscription
SET address = REPLACE(address, 'Домодедовская', 'Борисовский проезд')
WHERE address ILIKE '%Домодедовская%';

-- 6. Удалить из созданной таблицы записи для всех читателей, у которых не указаны паспортные данные.
DELETE FROM Readers_no_subscription
WHERE passport_data IS NULL OR TRIM(passport_data) = '';

-- 7. Посчитать количество книг, взятых в библиотеке каждым из читателей.
SELECT r.reader_id, r.last_name, r.first_name, COUNT(s.book_id) AS books_count
FROM Readers r
LEFT JOIN Subscription s ON r.reader_id = s.reader_id
GROUP BY r.reader_id, r.last_name, r.first_name;
