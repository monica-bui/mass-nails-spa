-- Keep existing service IDs and the prices and durations stored on past bookings.
UPDATE services SET duration = 30, price = 25, active = 1 WHERE name = 'Classic Manicure';
UPDATE services SET duration = 45, price = 45, active = 1 WHERE name = 'Spa Pedicure';
UPDATE services SET duration = 45, price = 40, active = 1 WHERE name = 'Gel Manicure';
UPDATE services SET duration = 60, price = 50, active = 1 WHERE name = 'Dip Powder Manicure';

INSERT INTO services (name, duration, price, color, category)
SELECT 'Dip Powder Manicure', 60, 50, '#845568', 'Hands'
WHERE NOT EXISTS (SELECT 1 FROM services WHERE name = 'Dip Powder Manicure');

-- Retire the extra demo offerings without deleting rows referenced by bookings.
UPDATE services SET active = 0
WHERE (id = 4 AND name = 'Polish Change')
   OR (id = 5 AND name = 'Nail Art Chat')
   OR (id = 6 AND name = 'Mani + Pedi Package');
