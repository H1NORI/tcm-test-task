START TRANSACTION;

INSERT INTO u (name)
VALUES
('nikita'),
('andrew'),
('vanya'),
('kolya');

INSERT INTO p (url)
VALUES
('http://localhost:4300/home'),
('http://localhost:4300/'),
('http://localhost:4300/tasks'),
('http://localhost:4300/quets');

INSERT INTO d (name)
VALUES
('desktop'),
('mobile'),
('tablet');

INSERT INTO pv (user_id, page_id, device_id, country, created_at, duration_ms)
VALUES
(1, 1, 1, 'UA', '2025-09-15 10:11:12', 350),
(2, 1, 2, 'UA', '2025-09-15 11:01:02', 900),
(1, 2, 2, 'PL', '2025-09-10 08:21:00', 120),
(4, 2, 2, 'KЯ', '2025-09-17 08:21:00', 20),
(1, 2, 2, 'PL', '2025-09-16 08:21:00', 120),
(3, 3, 1, 'UA', '2025-09-16 09:01:00', 220);

COMMIT;