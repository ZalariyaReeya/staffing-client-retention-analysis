Microsoft Windows [Version 10.0.26300.10251]
(c) Microsoft Corporation. All rights reserved.

C:\Users\DELL>mysql -u root -p
Enter password: ********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 11
Server version: 8.0.46 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE IF NOT EXISTS client_db;
Query OK, 1 row affected, 1 warning (0.01 sec)

mysql> USE client_db;
Database changed
mysql> DROP TABLE IF EXISTS revenue;
Query OK, 0 rows affected (0.02 sec)

mysql> DROP TABLE IF EXISTS contracts;
Query OK, 0 rows affected (0.01 sec)

mysql> DROP TABLE IF EXISTS clients;
Query OK, 0 rows affected (0.02 sec)

mysql> CREATE TABLE clients (
    ->     client_id      INT PRIMARY KEY,
    ->     client_name    VARCHAR(100) NOT NULL,
    ->     industry       VARCHAR(50),
    ->     region         VARCHAR(50),
    ->     signup_date    DATE NOT NULL,
    ->     client_status  VARCHAR(20) DEFAULT 'Active',
    ->     churn_date     DATE,
    ->     churn_reason   VARCHAR(100)
    -> );
Query OK, 0 rows affected (0.02 sec)

mysql> CREATE TABLE contracts (
    ->     contract_id     INT PRIMARY KEY,
    ->     client_id       INT NOT NULL,
    ->     start_date      DATE NOT NULL,
    ->     end_date        DATE,
    ->     placement_type  VARCHAR(30),
    ->     headcount       INT,
    ->     contract_value  DECIMAL(12,2),
    ->     FOREIGN KEY (client_id) REFERENCES clients(client_id)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> CREATE TABLE revenue (
    ->     invoice_id    INT PRIMARY KEY,
    ->     client_id     INT NOT NULL,
    ->     invoice_date  DATE NOT NULL,
    ->     amount        DECIMAL(12,2),
    ->     service_type  VARCHAR(30),
    ->     FOREIGN KEY (client_id) REFERENCES clients(client_id)
    -> );
Query OK, 0 rows affected (0.03 sec)

mysql> INSERT INTO clients (client_id, client_name, industry, region, signup_date, client_status, churn_date, churn_reason) VALUES
    -> (1,  'Acme Logistics',       'Logistics',     'North', '2024-01-15','Active',  NULL,         NULL),
    -> (2,  'BrightCare Health',    'Healthcare',    'South', '2024-01-22','Active',  NULL,         NULL),
    -> (3,  'Cornerstone Build',    'Construction',  'East',  '2024-02-05','Churned', '2024-07-10', 'Went in-house'),
    -> (4,  'Delta Foods',          'Food Service',  'West',  '2024-02-18','Active',  NULL,         NULL),
    -> (5,  'Evergreen Retail',     'Retail',        'North', '2024-03-03','Paused',  NULL,         NULL),
    -> (6,  'Falcon IT',            'Technology',    'South', '2024-03-19','Active',  NULL,         NULL),
    -> (7,  'Granite Manufacturing','Manufacturing', 'East',  '2024-04-08','Churned', '2024-09-15', 'Price / competitor'),
    -> (8,  'Harbor Hospitality',   'Hospitality',   'West',  '2024-04-21','Active',  NULL,         NULL),
    -> (9,  'Ironclad Security',    'Security',      'North', '2024-05-12','Active',  NULL,         NULL),
    -> (10, 'Juniper Pharma',       'Healthcare',    'South', '2024-05-27','Active',  NULL,         NULL);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO contracts (contract_id, client_id, start_date, end_date,placement_type, headcount, contract_value) VALUES
    -> (101, 1, '2024-01-20', '2024-04-20', 'Temp',              10,  60000.00),
    -> (102, 1, '2024-06-01', '2024-09-01', 'Contract-to-hire',   5,  45000.00),
    -> (103, 2, '2024-02-01', NULL,         'Perm',               3,  90000.00),
    -> (104, 3, '2024-02-10', '2024-07-05', 'Temp',              20, 120000.00),
    -> (105, 4, '2024-02-25', '2024-05-25', 'Payroll-only',       8,  24000.00),
    -> (106, 4, '2024-07-01', '2024-10-01', 'Temp',              12,  72000.00),
    -> (107, 5, '2024-03-10', '2024-06-10', 'Temp',               6,  36000.00),
    -> (108, 6, '2024-03-25', NULL,         'Perm',               4, 110000.00),
    -> (109, 7, '2024-04-15', '2024-09-10', 'Temp',              15,  90000.00),
    -> (110, 8, '2024-04-28', '2024-07-28', 'Payroll-only',       9,  27000.00),
    -> (111, 8, '2024-08-01', NULL,         'Temp',               7,  42000.00),
    -> (112, 9, '2024-05-18', '2024-08-18', 'Temp',               5,  30000.00),
    -> (113,10, '2024-06-01', NULL,         'Perm',               2,  60000.00);
Query OK, 13 rows affected (0.01 sec)
Records: 13  Duplicates: 0  Warnings: 0

mysql>
mysql> INSERT INTO revenue (invoice_id, client_id, invoice_date, amount, service_type) VALUES
    -> (201, 1, '2024-02-01', 20000.00, 'Staffing'),
    -> (202, 1, '2024-03-01', 20000.00, 'Staffing'),
    -> (203, 1, '2024-04-01', 20000.00, 'Staffing'),
    -> (204, 1, '2024-06-01', 15000.00, 'Staffing'),
    -> (205, 1, '2024-07-01', 15000.00, 'Staffing'),
    -> (206, 2, '2024-03-01', 30000.00, 'Staffing'),
    -> (207, 2, '2024-04-01', 30000.00, 'Staffing'),
    -> (208, 2, '2024-05-01', 30000.00, 'Staffing'),
    -> (209, 3, '2024-03-01', 40000.00, 'Staffing'),
    -> (210, 3, '2024-04-01', 40000.00, 'Staffing'),
    -> (211, 3, '2024-05-01', 40000.00, 'Staffing'),
    -> (212, 4, '2024-03-01',  8000.00, 'Payroll'),
    -> (213, 4, '2024-04-01',  8000.00, 'Payroll'),
    -> (214, 4, '2024-05-01',  8000.00, 'Payroll'),
    -> (215, 4, '2024-07-01', 24000.00, 'Staffing'),
    -> (216, 4, '2024-08-01', 24000.00, 'Staffing'),
    -> (217, 5, '2024-04-01', 12000.00, 'Staffing'),
    -> (218, 5, '2024-05-01', 12000.00, 'Staffing'),
    -> (219, 5, '2024-06-01', 12000.00, 'Staffing'),
    -> (220, 6, '2024-04-01', 27000.00, 'Staffing'),
    -> (221, 6, '2024-05-01', 27000.00, 'Staffing'),
    -> (222, 6, '2024-06-01', 27000.00, 'Staffing'),
    -> (223, 6, '2024-07-01', 27000.00, 'Staffing'),
    -> (224, 7, '2024-05-01', 30000.00, 'Staffing'),
    -> (225, 7, '2024-06-01', 30000.00, 'Staffing'),
    -> (226, 7, '2024-07-01', 30000.00, 'Staffing'),
    -> (227, 8, '2024-05-01',  9000.00, 'Payroll'),
    -> (228, 8, '2024-06-01',  9000.00, 'Payroll'),
    -> (229, 8, '2024-07-01',  9000.00, 'Payroll'),
    -> (230, 8, '2024-08-01', 14000.00, 'Staffing'),
    -> (231, 8, '2024-09-01', 14000.00, 'Staffing'),
    -> (232, 9, '2024-06-01', 10000.00, 'Staffing'),
    -> (233, 9, '2024-07-01', 10000.00, 'Staffing'),
    -> (234, 9, '2024-08-01', 10000.00, 'Staffing'),
    -> (235,10, '2024-07-01', 20000.00, 'Staffing'),
    -> (236,10, '2024-08-01', 20000.00, 'Staffing'),
    -> (237,10, '2024-09-01', 20000.00, 'Staffing');
Query OK, 37 rows affected (0.01 sec)
Records: 37  Duplicates: 0  Warnings: 0

mysql> SELECT 'clients' AS table_name, COUNT(*) AS `rows` FROM clients
    -> UNION ALL SELECT 'contracts', COUNT(*) FROM contracts
    -> UNION ALL SELECT 'revenue',   COUNT(*) FROM revenue;
+------------+------+
| table_name | rows |
+------------+------+
| clients    |   10 |
| contracts  |   13 |
| revenue    |   37 |
+------------+------+
3 rows in set (0.00 sec)

mysql> WITH first_activity AS (
    ->     SELECT client_id, MIN(invoice_date) AS first_invoice_date
    ->
    ->     FROM revenue
    ->     GROUP BY client_id
    -> ),
    -> cohort_base AS (
    -> SELECT c.client_id,
    ->            DATE_FORMAT(f.first_invoice_date, '%Y-%m') AS cohort_month
    ->     FROM clients c
    ->     JOIN first_activity f ON c.client_id = f.client_id
    -> )
    -> SELECT
    ->     b.cohort_month AS `Cohort (First Paid Month)`,
    ->     COUNT(DISTINCT b.client_id) AS `Total Clients`,
    ->     COUNT(DISTINCT CASE WHEN DATE_FORMAT(r.invoice_date,'%Y-%m') = b.cohort_month THEN r.client_id END) AS `Month 0`,
    ->     COUNT(DISTINCT CASE WHEN DATE_FORMAT(r.invoice_date,'%Y-%m') = DATE_FORMAT(DATE_ADD(STR_TO_DATE(CONCAT(b.cohort_month,'-01'),'%Y-%m-%d'), INTERVAL 1 MONTH),'%Y-%m') THEN r.client_id END) AS `Month 1`,
    ->     COUNT(DISTINCT CASE WHEN DATE_FORMAT(r.invoice_date,'%Y-%m') = DATE_FORMAT(DATE_ADD(STR_TO_DATE(CONCAT(b.cohort_month,'-01'),'%Y-%m-%d'), INTERVAL 2 MONTH),'%Y-%m') THEN r.client_id END) AS `Month 2`,
    ->     COUNT(DISTINCT CASE WHEN DATE_FORMAT(r.invoice_date,'%Y-%m') = DATE_FORMAT(DATE_ADD(STR_TO_DATE(CONCAT(b.cohort_month,'-01'),'%Y-%m-%d'), INTERVAL 3 MONTH),'%Y-%m') THEN r.client_id END) AS `Month 3`,
    ->     COUNT(DISTINCT CASE WHEN DATE_FORMAT(r.invoice_date,'%Y-%m') = DATE_FORMAT(DATE_ADD(STR_TO_DATE(CONCAT(b.cohort_month,'-01'),'%Y-%m-%d'), INTERVAL 4 MONTH),'%Y-%m') THEN r.client_id END) AS `Month 4`
    -> FROM cohort_base b
    -> LEFT JOIN revenue r ON b.client_id = r.client_id
    -> GROUP BY b.cohort_month
    -> ORDER BY b.cohort_month;
+---------------------------+---------------+---------+---------+---------+---------+---------+
| Cohort (First Paid Month) | Total Clients | Month 0 | Month 1 | Month 2 |Month 3 | Month 4 |
+---------------------------+---------------+---------+---------+---------+---------+---------+
| 2024-02                   |             1 |       1 |       1 |       1 |      0 |       1 |
| 2024-03                   |             3 |       3 |       3 |       3 |      0 |       1 |
| 2024-04                   |             2 |       2 |       2 |       2 |      1 |       0 |
| 2024-05                   |             2 |       2 |       2 |       2 |      1 |       1 |
| 2024-06                   |             1 |       1 |       1 |       1 |      0 |       0 |
| 2024-07                   |             1 |       1 |       1 |       1 |      0 |       0 |
+---------------------------+---------------+---------+---------+---------+---------+---------+
6 rows in set (0.00 sec)

mysql> SELECT
    ->     DATE_FORMAT(signup_date,'%Y-%m') AS cohort_month,
    ->     COUNT(client_id) AS total_clients,
    ->     SUM(CASE WHEN client_status = 'Churned' THEN 1 ELSE 0 END) AS churned_clients,
    ->     ROUND(SUM(CASE WHEN client_status = 'Churned' THEN 1 ELSE 0 END)
    ->           / COUNT(client_id) * 100, 2) AS churn_rate_percentage
    -> FROM clients
    -> GROUP BY DATE_FORMAT(signup_date,'%Y-%m')
    -> ORDER BY cohort_month;
+--------------+---------------+-----------------+-----------------------+
| cohort_month | total_clients | churned_clients | churn_rate_percentage |
+--------------+---------------+-----------------+-----------------------+
| 2024-01      |             2 |               0 |                  0.00 |
| 2024-02      |             2 |               1 |                 50.00 |
| 2024-03      |             2 |               0 |                  0.00 |
| 2024-04      |             2 |               1 |                 50.00 |
| 2024-05      |             2 |               0 |                  0.00 |
+--------------+---------------+-----------------+-----------------------+
5 rows in set (0.00 sec)

mysql> SELECT
    ->     churn_reason,
    ->     COUNT(client_id) AS number_of_clients_lost
    -> FROM clients
    -> WHERE client_status = 'Churned'
    -> GROUP BY churn_reason
    -> ORDER BY number_of_clients_lost DESC;
+--------------------+------------------------+
| churn_reason       | number_of_clients_lost |
+--------------------+------------------------+
| Went in-house      |                      1 |
| Price / competitor |                      1 |
+--------------------+------------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    ->     CASE WHEN contract_count = 1 THEN 'One-time Buyer'
    ->          ELSE 'Repeat Buyer (2+)' END AS buyer_type,
    ->     COUNT(client_id) AS number_of_clients
    -> FROM (
    ->     SELECT client_id, COUNT(contract_id) AS contract_count
    ->     FROM contracts
    ->     GROUP BY client_id
    -> ) t
    -> GROUP BY CASE WHEN contract_count = 1 THEN 'One-time Buyer'
    ->               ELSE 'Repeat Buyer (2+)' END;
+-------------------+-------------------+
| buyer_type        | number_of_clients |
+-------------------+-------------------+
| Repeat Buyer (2+) |                 3 |
| One-time Buyer    |                 7 |
+-------------------+-------------------+
2 rows in set (0.00 sec)

mysql> SELECT
    ->     c.client_name,
    ->     COUNT(ct.contract_id) AS total_contracts_bought,
    ->     SUM(ct.contract_value) AS total_revenue_value
    -> FROM clients c
    -> JOIN contracts ct ON c.client_id = ct.client_id
    -> GROUP BY c.client_name
    -> HAVING COUNT(ct.contract_id) > 1
    -> ORDER BY total_contracts_bought DESC;
+--------------------+------------------------+---------------------+
| client_name        | total_contracts_bought | total_revenue_value |
+--------------------+------------------------+---------------------+
| Acme Logistics     |                      2 |           105000.00 |
| Delta Foods        |                      2 |            96000.00 |
| Harbor Hospitality |                      2 |            69000.00 |
+--------------------+------------------------+---------------------+
3 rows in set (0.00 sec)

mysql>
