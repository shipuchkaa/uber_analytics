SELECT
    booking_status,
    round(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()) AS percent
FROM uber_drives
GROUP BY booking_status;