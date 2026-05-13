INSERT INTO transaction_types (transaction_type)
VALUES
('Send Money'),
('Cash In'),
('Cash Out'),
('Merchant Payment'),
('Mobile Recharge');

INSERT INTO agents (agent_name, district)
VALUES
('Rahim Enterprise', 'Dhaka'),
('Karim Telecom', 'Chattogram'),
('Molla Store', 'Khulna'),
('Hasan Traders', 'Rajshahi'),
('Nayeem Point', 'Sylhet');

INSERT INTO merchants (merchant_name, category)
VALUES
('Daraz', 'E-commerce'),
('Foodpanda', 'Food Delivery'),
('Shwapno', 'Retail'),
('Evaly', 'E-commerce'),
('Pathao', 'Transport');
INSERT INTO customers
(full_name, gender, district, registration_date)
VALUES

('Arif Hasan', 'Male', 'Dhaka', '2024-01-15'),

('Nusrat Jahan', 'Female', 'Khulna', '2024-02-10'),

('Sabbir Ahmed', 'Male', 'Sylhet', '2024-03-05'),

('Tanvir Islam', 'Male', 'Dhaka', '2024-04-12'),

('Mim Akter', 'Female', 'Rajshahi', '2024-05-01');


INSERT INTO transactions
(
    customer_id,
    agent_id,
    merchant_id,
    type_id,
    transaction_date,
    amount,
    status,
    payment_method
)

VALUES

(1, 1, 1, 4, '2025-01-10 10:30:00', 2500, 'Success', 'App'),

(2, 2, 2, 1, '2025-01-11 12:15:00', 1200, 'Success', 'QR'),

(3, 3, 3, 2, '2025-01-12 15:20:00', 5000, 'Failed', 'Agent'),

(4, 1, 5, 3, '2025-01-13 19:00:00', 8000, 'Success', 'USSD'),

(5, 4, 4, 5, '2025-01-14 20:45:00', 300, 'Pending', 'App');

