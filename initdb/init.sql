CREATE TABLE IF NOT EXISTS default.uber_drives
(
    `date` Date,
    `time` String,
    `booking_id` String,
    `booking_status` String,
    `customer_id` String,
    `vehicle_type` String,
    `pickup_location` String,
    `drop_location` String,
    `avg_vtat` Nullable(String),
    `avg_ctat` Nullable(String),
    `cancelled_cust` String DEFAULT 0,
    `reason_cancelling_cust` Nullable(String),
    `cancelled_driver` String DEFAULT 0,
    `reason_cancelling_driver` Nullable(String),
    `incomplete` String DEFAULT 0,
    `incomplete_reason` Nullable(String),
    `amount` String DEFAULT 0,
    `ride_distance` String DEFAULT 0,
    `driver_rating` Nullable(String),
    `customer_rating` Nullable(String),
    `payment_method` Nullable(String)
)
ENGINE = MergeTree
ORDER BY date;

------------------------------------------

INSERT INTO default.uber_drives
SELECT *
FROM file('uber_drives_with_names.csv', CSVWithNames);

------------------------------------------

ALTER TABLE uber_drives
ADD COLUMN ride_datetime DateTime;

------------------------------------------

ALTER TABLE uber_drives
UPDATE ride_datetime = parseDateTimeBestEffort(concat(toString(date), ' ', time))
WHERE ride_datetime IS NULL;

------------------------------------------

ALTER TABLE uber_drives
UPDATE ride_datetime = parseDateTimeBestEffort(concat(toString(date), ' ', time))
WHERE ride_datetime = '1970-01-01 00:00:00';

------------------------------------------

ALTER TABLE uber_drives
UPDATE avg_vtat = NULL
WHERE avg_vtat = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE avg_ctat = NULL
WHERE avg_ctat = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE cancelled_cust = 0
WHERE cancelled_cust = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE reason_cancelling_cust = NULL
WHERE reason_cancelling_cust = 'null';

------------------------------------------

 ALTER TABLE uber_drives
UPDATE cancelled_driver = 0
WHERE cancelled_driver = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE reason_cancelling_driver = NULL
WHERE reason_cancelling_driver = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE incomplete = 0
WHERE incomplete = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE incomplete_reason = NULL
WHERE incomplete_reason = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE amount = 0
WHERE amount = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE ride_distance = 0
WHERE ride_distance = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE driver_rating = NULL
WHERE driver_rating = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE customer_rating = NULL
WHERE customer_rating = 'null';

------------------------------------------

ALTER TABLE uber_drives
UPDATE payment_method = NULL
WHERE payment_method = 'null';

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN avg_vtat Nullable(Float32);

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN avg_ctat Nullable(Float32);

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN cancelled_cust Bool DEFAULT 0;

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN cancelled_driver Bool DEFAULT 0;

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN incomplete Bool DEFAULT 0;

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN amount UInt16 DEFAULT 0;

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN ride_distance Float32 DEFAULT 0;

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN driver_rating Nullable(Float32);

------------------------------------------

ALTER TABLE uber_drives
MODIFY COLUMN customer_rating Nullable(Float32);


