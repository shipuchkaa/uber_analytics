SELECT
  toDayOfWeek(date) AS dow,
  toHour(ride_datetime)       AS hour,
  countIf(booking_status LIKE '%complete%') AS rides
FROM uber_drives
GROUP BY dow, hour
ORDER BY dow, hour;