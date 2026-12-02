--CUSTOMERS melumatlari
INSERT INTO customers VALUES (101, 'Aysel Memmedova',   'Baku',      'Affluent', DATE '2025-01-15');
INSERT INTO customers VALUES (102, 'Elvin Huseynov',   'Sumqayit',  'Mass',     DATE '2025-02-03');
INSERT INTO customers VALUES (103, 'Nigar Eliyeva',    'Ganja',     'VIP',      DATE '2024-11-20');
INSERT INTO customers VALUES (104, 'Murad Quliyev',    NULL,        'Mass',     DATE '2025-03-10'); 
INSERT INTO customers VALUES (105, 'Leyla Ibrahimova', 'Baku',      'Affluent', DATE '2025-04-01'); 

--CARDS melumatlari
INSERT INTO cards VALUES (1001, 101, 'Credit', 5000.00, 'Active');
INSERT INTO cards VALUES (1002, 102, 'Debit',  NULL,    'Active'); 
INSERT INTO cards VALUES (1003, 103, 'Credit', 15000.00,'Active');
INSERT INTO cards VALUES (1004, 104, 'Debit',  NULL,    'Blocked');
INSERT INTO cards VALUES (1005, 105, 'Credit', 7000.00, 'Active'); 

--TRANSACTIONS melumatlari
INSERT INTO transactions VALUES (5001, 1001, DATE '2025-05-05', 120.50,  'Groceries',   'Approved', 'POS');
INSERT INTO transactions VALUES (5002, 1001, DATE '2025-05-18', 340.00,  'Electronics', 'Approved', 'Online');
INSERT INTO transactions VALUES (5003, 1001, DATE '2025-06-04', 210.00,  'Dining',      'Approved', 'POS');
INSERT INTO transactions VALUES (5004, 1001, DATE '2025-06-22', 2450.00, 'Travel',      'Approved', 'Online'); 
INSERT INTO transactions VALUES (5005, 1001, DATE '2025-06-25', 800.00,  'Travel',      'Declined', 'Online');

INSERT INTO transactions VALUES (5006, 1002, DATE '2025-05-10', 45.00,   'Groceries',   'Approved', 'POS');
INSERT INTO transactions VALUES (5007, 1002, DATE '2025-05-27', 90.00,   'Utilities',   'Approved', 'Online');
INSERT INTO transactions VALUES (5008, 1002, DATE '2025-06-11', 60.00,   NULL,          'Approved', 'ATM');    
INSERT INTO transactions VALUES (5009, 1002, DATE '2025-06-15', 150.00,  'Groceries',   'Declined', 'POS');

INSERT INTO transactions VALUES (5010, 1003, DATE '2025-05-02', 950.00,  'Travel',      'Approved', 'Online');
INSERT INTO transactions VALUES (5011, 1003, DATE '2025-05-19', 1200.00, 'Luxury',      'Approved', 'POS');
INSERT INTO transactions VALUES (5012, 1003, DATE '2025-06-08', 640.00,  'Dining',      'Approved', 'POS');
INSERT INTO transactions VALUES (5013, 1003, DATE '2025-06-29', 3100.00, 'Luxury',      'Approved', 'Online');

INSERT INTO transactions VALUES (5014, 1004, DATE '2025-05-14', 75.00,   'Groceries',   'Approved', 'POS');
INSERT INTO transactions VALUES (5015, 1004, DATE '2025-06-01', 120.00,  'Electronics', 'Declined', 'Online'); 

COMMIT;
