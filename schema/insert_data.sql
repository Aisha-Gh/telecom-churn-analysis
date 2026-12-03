USE telecom_churn;

INSERT INTO customers (full_name, gender, birth_date, city, signup_date, segment)
VALUES
('Ahmed Ali', 'Male', '1990-05-15', 'Riyadh', '2022-01-10', 'Individual'),
('Sara Mohammed', 'Female', '1995-08-22', 'Jeddah', '2023-03-05', 'Individual'),
('Khalid Omar', 'Male', '1985-11-30', 'Riyadh', '2021-06-15', 'Business'),
('Noura Saad', 'Female', '1992-02-18', 'Dammam', '2023-09-20', 'Individual'),
('Faisal Abdullah', 'Male', '1988-07-07', 'Jeddah', '2020-12-01', 'Business');

SELECT * FROM customers;

INSERT INTO subscriptions (customer_id, service_type, plan_name, plan_tier, monthly_fee, start_date, end_date, contract_type, status, payment_method)
VALUES
(1, 'Mobile', 'Basic 5GB', 'Basic', 50.00, '2022-01-15', NULL, 'Monthly', 'Active', 'Card'),
(1, 'Internet', 'Premium 100GB', 'Premium', 150.00, '2022-02-01', NULL, 'Annual', 'Active', 'Transfer'),
(2, 'Mobile', 'Premium 50GB', 'Premium', 120.00, '2023-03-10', NULL, 'Monthly', 'Active', 'Card'),
(3, 'Mobile', 'VIP Unlimited', 'VIP', 300.00, '2021-06-20', '2024-06-20', 'Annual', 'Active', 'AutoPay'),
(3, 'Landline', 'Basic Landline', 'Basic', 80.00, '2021-07-01', NULL, 'Monthly', 'Active', 'Cash'),
(4, 'Internet', 'Basic 10GB', 'Basic', 60.00, '2023-09-25', NULL, 'Monthly', 'Active', 'Card'),
(5, 'Mobile', 'Premium 50GB', 'Premium', 130.00, '2020-12-05', '2024-12-05', 'Annual', 'Active', 'Transfer'),
(5, 'Internet', 'VIP 500GB', 'VIP', 250.00, '2021-01-15', NULL, 'Annual', 'Active', 'AutoPay');


SELECT * FROM subscriptions;

INSERT INTO usage_records (subscription_id, usage_date, usage_type, quantity)
VALUES
(1, '2023-10-01', 'call', 120.00),
(1, '2023-10-01', 'data', 2.50),
(1, '2023-10-02', 'sms', 15.00),
(2, '2023-10-01', 'data', 45.00),
(2, '2023-10-02', 'data', 12.00),
(3, '2023-10-01', 'call', 60.00),
(3, '2023-10-02', 'data', 1.20),
(4, '2023-10-01', 'call', 300.00),
(4, '2023-10-02', 'data', 8.00),
(5, '2023-10-01', 'call', 200.00),
(6, '2023-10-01', 'data', 15.00),
(6, '2023-10-02', 'data', 5.00),
(7, '2023-10-01', 'call', 150.00),
(7, '2023-10-02', 'data', 3.00),
(8, '2023-10-01', 'data', 100.00);

SELECT * FROM usage_records;

INSERT INTO payments (subscription_id, payment_date, amount, payment_status, payment_method)
VALUES
(1, '2023-10-05', 50.00, 'Paid', 'Card'),
(2, '2023-10-05', 150.00, 'Paid', 'Transfer'),
(3, '2023-10-06', 120.00, 'Late', 'Card'),
(4, '2023-10-01', 300.00, 'Paid', 'AutoPay'),
(5, '2023-10-03', 80.00, 'Paid', 'Cash'),
(6, '2023-10-07', 130.00, 'Paid', 'Transfer'),
(7, '2023-10-02', 130.00, 'Paid', 'Transfer'),
(8, '2023-10-04', 250.00, 'Paid', 'AutoPay'),
(1, '2023-11-05', 50.00, 'Paid', 'Card'),
(3, '2023-11-06', 120.00, 'Failed', 'Card'),
(6, '2023-11-07', 60.00, 'Failed', 'Card'),
(7, '2023-11-02', 130.00, 'Late', 'Transfer');

SELECT * FROM payments;

INSERT INTO complaints (subscription_id, complaint_date, complaint_type, resolution_status, resolution_date)
VALUES
(3, '2023-09-15', 'Network', 'Unresolved', NULL),
(4, '2023-10-20', 'Billing', 'Resolved', '2023-10-25'),
(6, '2023-10-10', 'Network', 'Pending', NULL),
(1, '2023-08-05', 'Service', 'Resolved', '2023-08-10'),
(2, '2023-11-01', 'Billing', 'Unresolved', NULL),
(7, '2023-10-12', 'Network', 'Resolved', '2023-10-18');

SELECT * FROM complaints;

INSERT INTO churn (subscription_id, churn_date, churn_reason, reactivation_date)
VALUES
(3, '2023-11-15', 'Too_Expensive', NULL),
(6, '2023-11-20', 'Bad_Service', NULL),
(2, '2023-08-01', 'Moved', '2023-09-01'),
(4, '2023-05-10', 'Competitor', NULL);

SELECT * FROM churn;

-- Update status to 'Cancelled' ONLY for churned subscriptions that were not reactivated
UPDATE subscriptions
SET status = 'Cancelled'
WHERE subscription_id IN (
    SELECT subscription_id FROM churn
    WHERE reactivation_date IS NULL
);