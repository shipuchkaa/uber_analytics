SELECT reason_cancelling_cust                             AS r_cust,
       round(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percent
FROM uber_drives
WHERE cancelled_cust = True
GROUP BY r_cust;