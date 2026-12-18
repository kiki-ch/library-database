USE Library;

INSERT INTO Publisher VALUES
(1, 'Editions Gallimard', 1911, 'https://www.gallimard.fr'),
(2, 'SNED', 1962, NULL);

INSERT INTO Author VALUES
(1, 'Albert Camus', NULL, NULL, 'France'),
(2, 'Kateb Yacine', NULL, NULL, 'Algeria'),
(3, 'Yasmina Khadra', NULL, NULL, 'Algeria');

INSERT INTO Book VALUES
('9781234567897', 'L Etranger', 1, '1942-01-01', 'Novel'),
('9789876543210', 'Nedjma', 2, '1956-01-01', 'Novel'),
('9781122334455', 'Le Serment des Barbares', 1, '1999-01-01', 'Novel');

INSERT INTO Member VALUES
(1, 'Ahmed Ben Ali', NULL, NULL, NULL),
(2, 'Fatima Zohra', NULL, NULL, NULL);

INSERT INTO WrittenBy VALUES
('9781234567897', 1),
('9789876543210', 2),
('9781122334455', 3);

INSERT INTO BookLoans VALUES
(1, '9781234567897', 1, '2026-01-10', NULL, '2026-01-24'),
(2, '9789876543210', 2, '2026-01-12', NULL, '2026-01-26');
