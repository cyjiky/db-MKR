--- UPDATE --- 

UPDATE events 
    SET 
        name = 'Rock Concert',
        event_type = 'CONCERT'
    WHERE id = 3;

UPDATE locations 
    SET address = 'Alexanderplz'
    WHERE id = 1;


--- SELECT --- 
SELECT *
    FROM events 
    WHERE event_datetime >= DATE_TRUNC('week', CURRENT_DATE) + INTERVAL '1 week'
        AND event_datetime < DATE_TRUNC('week', CURRENT_DATE) + INTERVAL '2 weeks';

SELECT COUNT(*) AS vip_types
    FROM ticket_types 
        WHERE type = 'VIP' and event_id = 3;


--- DELETE --- 
DELETE FROM events
    WHERE id = 3;

DELETE FROM locations
    WHERE 
        id = 2;