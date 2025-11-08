SELECT
    customer_rating AS rating,
    uniqExact(customer_id) AS n_customers
FROM uber_drives
WHERE customer_rating > 0
GROUP BY rating
ORDER BY rating;