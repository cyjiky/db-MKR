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
        (3, 300, 'VIP', 40), 
        (3, 50, 'STUDENT', 5000), 
        (3, 100, 'DEFAULT', 9960);
