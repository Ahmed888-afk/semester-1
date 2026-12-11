-- W1
SELECT m.membership, COUNT(*) AS trips, ROUND(SUM(t.cost), 2) AS total_cost
FROM trips t
JOIN members m ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY trips DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS trips
FROM trips t
JOIN members m ON t.member_id = m.member_id
GROUP BY m.member_id
HAVING COUNT(*) > 10
ORDER BY trips DESC, m.last_name ASC;
-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;
-- W4
SELECT s.name, COUNT(*) AS trips
FROM trips t
JOIN stations s ON t.start_station = s.station_id
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id
HAVING COUNT(*) > 5
ORDER BY trips DESC, s.name ASC;

-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id
HAVING SUM(t.cost) > 50
ORDER BY total DESC;
