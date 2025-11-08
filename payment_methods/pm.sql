SELECT payment_method,
       round(
               COUNT(*)
       ) AS amount
FROM uber_drives
WHERE booking_status = 'Completed'
GROUP BY payment_method
ORDER BY amount DESC;