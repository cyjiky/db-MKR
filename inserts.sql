INSERT INTO locations (name, address, city, parking, capacity)
    VALUES 
        ('Arena', 'address_1', 'Berlin', FALSE, 10000),
        ('Hall', 'address_2', 'Leipzig', TRUE, 5000),
        ('Stadium', 'address_3', 'London', FALSE, 15000);

INSERT INTO events (location_id, name, event_datetime, event_type)
    VALUES
        (1, 'Winter Festival', '2026-12-20 19:00:00', 'FESTIVAL'),
        (3, 'secret_fest', '2026-12-30 22:30:00', 'FESTIVAL'),
        (2, 'Familie Abend', '2027-03-02 18:00:00', 'THEATER');

INSERT INTO ticket_types (event_id, price, type, total_quantity)
    VALUES 
        (3, 200.00, 'VIP', 200), 
        (3, 80.00, 'STUDENT', 1000), 
        (3, 100.00, 'DEFAULT', 3800),
        (2, 300.00, 'VIP', 40), 
        (2, 50.00, 'STUDENT', 5000), 
        (2, 100.00, 'DEFAULT', 9960),
        (1, 150.00, 'VIP', 500), 
        (1, 35.00, 'STUDENT', 2000), 
        (1, 60.00, 'DEFAULT', 7500);

INSERT INTO clients (first_name, last_name, phone_number, password_hash, email)
    VALUES
        ('Luna', 'Müller', '+49 170 234 2356', 'password_hash_1', 'luna_email@example.com'),
        ('Andrea', 'Till', '+49 195 567 2345', 'password_hash_2', 'andrea_email@example.com'),
        ('Bruno', 'Zimmermann', '+49 934 457 2346', 'password_hash_3', 'bruno_email@example.com');

INSERT INTO orders (client_id, total_price, status, order_date)
    VALUES
        (1, 100.00, 'PAID', '2026-12-10 11:40:45+01'),
        (2, 50.00, 'PAID', '2026-11-15 14:20:00+01'),
        (3, 300.00, 'PENDING', CURRENT_TIMESTAMP);


INSERT INTO tickets (ticket_type_id, order_id, ticket_code, seat_info, price)
    VALUES
        (4, 3, 'hQm2KkT5Jt7VYQi3F7Wzf.}z', 'Sector A, Row 1, Seat 1', 300.00),
        (5, 2, '–7&Gj,B.Uu5djh[ua0aY&%%/', 'Sector C, Row 12, Seat 8', 50.00),
        (6, 1, 'G;FCKS]rd{si!lKka3H]{k9w', 'Sector B, Row 5, Seat 14', 100.00);