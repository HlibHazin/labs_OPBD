CREATE TABLE EventTickets (
    TicketID SERIAL PRIMARY KEY,
    EventName VARCHAR(200) NOT NULL,
    VisitorName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL CHECK (Price >= 0),
    Category VARCHAR(50) DEFAULT 'Standard',
    PurchaseDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Email VARCHAR(255) UNIQUE NOT NULL,
    IsRefundable BOOLEAN GENERATED ALWAYS AS (Price > 1000) STORED
);

INSERT INTO EventTickets (EventName, VisitorName, Price, Email, Category) VALUES
('Концерт Океан Ельзи', 'Гліб Іванов', 1500.00, 'gleb.ivanov@email.com', 'VIP'),
('Концерт Океан Ельзи', 'Максим Коваленко', 800.00, 'max.kov@test.com', 'Standard'),
('IT Cluster Meetup', 'Олександр Петров', 0.00, 'alex.p@it.kh.ua', 'Standard'),
('IT Cluster Meetup', 'Дмитро Бондаренко', 0.00, 'dimon@it.kh.ua', 'Standard'),
('Kharkiv Football Match', 'Андрій Шевченко', 450.00, 'sheva7@football.ua', 'Premium'),
('Kharkiv Football Match', 'Михайло Мудрик', 450.00, 'mudryk@football.ua', 'Premium'),
('StandUp Show', 'Микола Ткач', 600.00, 'tkach.m@joke.com', 'Standard'),
('StandUp Show', 'Олена Кравець', 900.00, 'olena.k@joke.com', 'VIP'),
('Tech Conference 2026', 'Артем Мороз', 2500.00, 'moroz.a@tech.com', 'VIP'),
('Tech Conference 2026', 'Ігор Сидорчук', 1200.00, 'igor.s@tech.com', 'Premium'),
('Балет "Лебедине озеро"', 'Марина Литовченко', 1100.00, 'marina.l@art.ua', 'Premium'),
('Балет "Лебедине озеро"', 'Світлана Соловей', 1100.00, 'sveta.s@art.ua', 'Premium'),
('Рок-фестиваль', 'Тілль Ліндеманн', 700.00, 'rammstein@rock.com', 'Standard'),
('Рок-фестиваль', 'Джон Бонджові', 700.00, 'johnbj@rock.com', 'Standard'),
('Кінопрем''єра', 'Ана Де Армас', 250.00, 'anna.d@cinema.com', 'Standard'),
('Кінопрем''єра', 'Том Круз', 250.00, 'cruz@cinema.com', 'Standard'),
('Виставка квітів', 'Тетяна квітка', 150.00, 'tanya.f@park.ua', 'Standard'),
('Виставка квітів', 'Ольга Ромашка', 150.00, 'olga.r@park.ua', 'Standard'),
('Вечірка на даху', 'Кирило Мельник', 2000.00, 'kyrylo@party.com', 'VIP'),
('Вечірка на даху', 'Юлія Савченко', 2000.00, 'yulia@party.com', 'VIP');

SELECT * FROM EventTickets WHERE EventName LIKE '%Океан Ельзи%'; -- Пошук за подією: Знайти всіх, хто йде на концерт Океану Ельзи.

SELECT * FROM EventTickets ORDER BY Price DESC LIMIT 5; -- Сортування за ціною: Вибрати 5 найдорожчих квитків (VIP-місця).

SELECT * FROM EventTickets WHERE Email LIKE '%@it.kh.ua'; -- Фільтр по доменах: Знайти користувачів з корпоративною поштою IT-кластера.

SELECT * FROM EventTickets WHERE Price BETWEEN 500 AND 1000; -- Діапазон цін: Квитки середнього сегменту (від 500 до 1000 грн).

SELECT * FROM EventTickets WHERE Category IN ('VIP', 'Premium'); -- Конкретні категорії: Вибрати лише VIP та Premium квитки.

SELECT * FROM EventTickets WHERE EventName LIKE '%Football%' OR EventName LIKE '%Рок%'; -- Комбінована умова: Знайти квитки на футбол або рок-фестиваль.

SELECT * FROM EventTickets ORDER BY TicketID OFFSET 5 LIMIT 5; -- Пейджинг: Показати другу "сторінку" квитків (пропустити 5, взяти наступні 5).

SELECT * FROM EventTickets WHERE VisitorName LIKE '%Шевченко%'; -- Пошук за прізвищем: Знайти всіх відвідувачів з прізвищем Шевченко.

SELECT * FROM EventTickets WHERE Price = 0; -- Безкоштовні квитки: Знайти квитки з ціною 0 (наприклад, для спікерів IT Meetup).

SELECT * FROM EventTickets WHERE NOT Category = 'Standard'; -- Логічне заперечення: Вибрати всі квитки, крім категорії 'Standard'.

UPDATE EventTickets SET Price = Price * 0.8 WHERE EventName LIKE '%Балет%'; -- Масова знижка: Зробити знижку 20% на всі квитки на балет.

UPDATE EventTickets SET Category = 'VIP', Price = 2000 WHERE VisitorName = 'Гліб Іванов'; -- Зміна статусу: Підняти категорію до VIP для конкретної людини (наприклад, Гліба).

UPDATE EventTickets SET Email = 'new_email@test.com' WHERE TicketID = 5; -- Виправлення помилок: Оновити пошту, якщо вона була введена неправильно.

UPDATE EventTickets SET Price = 250 WHERE Price < 200; -- Націнка: Підняти ціну на всі квитки, де ціна була менше 200 грн (інфляція).

UPDATE EventTickets SET EventName = 'Global Tech 2026' WHERE EventName = 'Tech Conference 2026'; -- Зміна події: Якщо подію перейменували (наприклад, Tech Conf на Global Tech).

DELETE FROM EventTickets WHERE TicketID = 10; -- Скасування за ID: Видалити квиток №10.

DELETE FROM EventTickets WHERE Price = 0; -- Очищення нульових цін: Видалити всі безкоштовні квитки.

DELETE FROM EventTickets WHERE EventName LIKE '%StandUp%'; -- Видалення за шаблоном: Видалити всі квитки на "StandUp Show".

DELETE FROM EventTickets WHERE VisitorName = 'Тілль Ліндеманн'; -- Видалення конкретної людини:

DELETE FROM EventTickets WHERE Category = 'Standard' AND Price < 300; -- Видалення за категорією та ціною: Видалити дешеві квитки категорії Standard.


TRUNCATE TABLE EventTickets RESTART IDENTITY;


SELECT * FROM EventTickets ORDER BY TicketID;
