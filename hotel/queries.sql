SELECT c.name,
       COUNT(*) total_bookings,
       STRING_AGG(h.name, ', ') hotels
FROM Booking b
JOIN Customer c USING(ID_customer)
JOIN Room r USING(ID_room)
JOIN Hotel h USING(ID_hotel)
GROUP BY c.name
HAVING COUNT(*) > 2;