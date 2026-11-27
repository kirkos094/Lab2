SELECT *
FROM readers
WHERE EXTRACT(YEAR FROM birthday) = 1990
  AND adress ILIKE '%Шипиловск%';

SELECT surname, person_name, phone_number
FROM readers
WHERE LEFT(surname, 1) IN ('А', 'Б', 'В');

DROP TABLE IF EXISTS selected_readers;

SELECT r.*
INTO selected_readers
FROM readers r
LEFT JOIN subscriptions s ON r.reader_code = s.reader_code
WHERE EXTRACT(YEAR FROM r.birthday) = 1990
  AND r.adress ILIKE '%Шипиловск%'
  AND s.reader_code IS NULL;

INSERT INTO selected_readers
SELECT *
FROM readers
WHERE phone_number IS NULL OR TRIM(phone_number) = '';

UPDATE selected_readers
SET adress = REPLACE(adress, 'ул. Домодедовская', 'Борисовский проезд')
WHERE adress ILIKE '%Домодедовск%';

DELETE FROM selected_readers
WHERE passport IS NULL OR passport = 0;

SELECT 
    r.reader_code,
    r.surname,
    r.person_name,
    COUNT(s.book_code) AS books_count
FROM readers r
LEFT JOIN subscriptions s ON r.reader_code = s.reader_code
GROUP BY r.reader_code, r.surname, r.person_name
ORDER BY r.reader_code;