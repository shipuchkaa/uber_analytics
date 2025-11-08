SELECT reason_cancelling_driver                        AS r_driver,
       round(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()) AS percent
FROM uber_drives
WHERE cancelled_driver = True
GROUP BY r_driver;