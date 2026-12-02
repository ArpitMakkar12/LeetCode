# Write your MySQL query statement below
SELECT u1.name,
    CASE 
        WHEN SUM(r1.distance) IS NOT NULL THEN SUM(r1.distance)
        ELSE 0
    END AS travelled_distance
FROM Users u1
LEFT JOIN Rides r1 ON u1.id = r1.user_id
GROUP BY u1.id
ORDER BY travelled_distance DESC, u1.name ASC