-- Branches
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (101, 'Downtown Chicago', 'Chicago, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (102, 'Lincoln Park', 'Chicago, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (103, 'Hyde Park', 'Chicago, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (104, 'West Loop', 'Chicago, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (105, 'Lakeview', 'Chicago, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (106, 'Evanston Central', 'Evanston, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (107, 'Davis Street', 'Evanston, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (108, 'Naperville Main', 'Naperville, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (109, 'Naperville South', 'Naperville, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (110, 'Oak Brook', 'Oak Brook, IL', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (111, 'Milwaukee Downtown', 'Milwaukee, WI', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (112, 'Wauwatosa', 'Wauwatosa, WI', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (113, 'Madison Capitol', 'Madison, WI', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (114, 'Green Bay East', 'Green Bay, WI', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (115, 'Indianapolis North', 'Indianapolis, IN', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (116, 'Indianapolis Downtown', 'Indianapolis, IN', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (117, 'Carmel', 'Carmel, IN', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (118, 'Columbus Downtown', 'Columbus, OH', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (119, 'Dublin', 'Dublin, OH', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (120, 'Cleveland Heights', 'Cleveland, OH', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (121, 'Denver Downtown', 'Denver, CO', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (122, 'Aurora', 'Aurora, CO', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (123, 'Boulder', 'Boulder, CO', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (124, 'Seattle Downtown', 'Seattle, WA', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (125, 'Bellevue', 'Bellevue, WA', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (126, 'Portland Pearl District', 'Portland, OR', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (127, 'Austin Downtown', 'Austin, TX', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (128, 'Round Rock', 'Round Rock, TX', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (129, 'Phoenix Central', 'Phoenix, AZ', 'Y');
INSERT INTO branches (branch_id, branch_name, city, is_active) VALUES (130, 'Scottsdale', 'Scottsdale, AZ', 'Y');

-- Customers
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1001, 'Michael Anderson', DATE '1988-04-12', 'michael.anderson@example.com', '312-555-0101');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1002, 'Emily Johnson', DATE '1992-09-23', 'emily.johnson@example.com', '312-555-0102');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1003, 'James Williams', DATE '1985-01-17', 'james.williams@example.com', '312-555-0103');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1004, 'Olivia Brown', DATE '1994-06-08', 'olivia.brown@example.com', '312-555-0104');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1005, 'Daniel Miller', DATE '1990-11-30', 'daniel.miller@example.com', '312-555-0105');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1006, 'Sophia Davis', DATE '1987-03-14', 'sophia.davis@example.com', '847-555-0106');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1007, 'Matthew Garcia', DATE '1991-07-19', 'matthew.garcia@example.com', '847-555-0107');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1008, 'Ava Martinez', DATE '1995-02-26', 'ava.martinez@example.com', '630-555-0108');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1009, 'Christopher Wilson', DATE '1983-12-05', 'christopher.wilson@example.com', '630-555-0109');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1010, 'Isabella Moore', DATE '1993-05-11', 'isabella.moore@example.com', '630-555-0110');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1011, 'Andrew Taylor', DATE '1986-08-21', 'andrew.taylor@example.com', '414-555-0111');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1012, 'Mia Thomas', DATE '1996-10-03', 'mia.thomas@example.com', '414-555-0112');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1013, 'Ethan Jackson', DATE '1989-02-15', 'ethan.jackson@example.com', '608-555-0113');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1014, 'Charlotte White', DATE '1991-12-27', 'charlotte.white@example.com', '920-555-0114');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1015, 'Ryan Harris', DATE '1984-07-09', 'ryan.harris@example.com', '317-555-0115');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1016, 'Amelia Martin', DATE '1997-04-18', 'amelia.martin@example.com', '317-555-0116');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1017, 'Jacob Thompson', DATE '1982-10-22', 'jacob.thompson@example.com', '317-555-0117');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1018, 'Harper Robinson', DATE '1990-01-06', 'harper.robinson@example.com', '614-555-0118');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1019, 'Nicholas Clark', DATE '1988-06-29', 'nicholas.clark@example.com', '614-555-0119');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1020, 'Evelyn Lewis', DATE '1994-03-02', 'evelyn.lewis@example.com', '216-555-0120');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1021, 'Benjamin Walker', DATE '1981-09-16', 'benjamin.walker@example.com', '303-555-0121');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1022, 'Abigail Hall', DATE '1993-11-24', 'abigail.hall@example.com', '303-555-0122');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1023, 'Samuel Allen', DATE '1987-05-07', 'samuel.allen@example.com', '720-555-0123');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1024, 'Grace Young', DATE '1995-08-13', 'grace.young@example.com', '206-555-0124');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1025, 'Alexander King', DATE '1986-02-28', 'alexander.king@example.com', '425-555-0125');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1026, 'Chloe Wright', DATE '1992-07-31', 'chloe.wright@example.com', '503-555-0126');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1027, 'William Scott', DATE '1984-04-04', 'william.scott@example.com', '512-555-0127');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1028, 'Lily Green', DATE '1996-12-09', 'lily.green@example.com', '512-555-0128');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1029, 'David Baker', DATE '1989-10-14', 'david.baker@example.com', '602-555-0129');
INSERT INTO customers (customer_id, full_name, dob, email, phone)
VALUES (1030, 'Sofia Adams', DATE '1991-03-20', 'sofia.adams@example.com', '480-555-0130');

-- Accounts
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2001, 1001, 101, 'SAVINGS', 'ACTIVE', 4200.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2002, 1002, 102, 'SAVINGS', 'ACTIVE', 1850.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2003, 1003, 103, 'CHECKING', 'ACTIVE', 6850.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2004, 1004, 104, 'SAVINGS', 'ACTIVE', 960.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2005, 1005, 105, 'SAVINGS', 'ACTIVE', 7350.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2006, 1006, 106, 'CHECKING', 'ACTIVE', 5200.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2007, 1007, 107, 'SAVINGS', 'ACTIVE', 12800.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2008, 1008, 108, 'SAVINGS', 'ACTIVE', 2400.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2009, 1009, 109, 'CHECKING', 'ACTIVE', 9100.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2010, 1010, 110, 'SAVINGS', 'ACTIVE', 3750.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2011, 1011, 111, 'SAVINGS', 'ACTIVE', 6400.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2012, 1012, 112, 'CHECKING', 'ACTIVE', 3250.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2013, 1013, 113, 'SAVINGS', 'ACTIVE', 8900.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2014, 1014, 114, 'SAVINGS', 'ACTIVE', 1150.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2015, 1015, 115, 'CHECKING', 'ACTIVE', 12400.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2016, 1016, 116, 'SAVINGS', 'ACTIVE', 5600.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2017, 1017, 117, 'SAVINGS', 'ACTIVE', 2800.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2018, 1018, 118, 'CHECKING', 'ACTIVE', 7800.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2019, 1019, 119, 'SAVINGS', 'ACTIVE', 4300.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2020, 1020, 120, 'SAVINGS', 'ACTIVE', 16200.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2021, 1021, 121, 'CHECKING', 'ACTIVE', 14500.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2022, 1022, 122, 'SAVINGS', 'ACTIVE', 2950.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2023, 1023, 123, 'SAVINGS', 'ACTIVE', 7100.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2024, 1024, 124, 'CHECKING', 'ACTIVE', 6800.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2025, 1025, 125, 'SAVINGS', 'ACTIVE', 9800.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2026, 1026, 126, 'SAVINGS', 'ACTIVE', 1850.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2027, 1027, 127, 'CHECKING', 'ACTIVE', 11200.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2028, 1028, 128, 'SAVINGS', 'ACTIVE', 5200.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2029, 1029, 129, 'SAVINGS', 'ACTIVE', 3400.00, DATE '2024-01-15');
INSERT INTO accounts (account_id, customer_id, branch_id, account_type, status, balance, opened_at)
VALUES (2030, 1030, 130, 'SAVINGS', 'ACTIVE', 8900.00, DATE '2024-01-15');

-- Transactions
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3001, 2001, 'DEPOSIT', 3250.00, 'USD', 'Biweekly payroll deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3002, 2002, 'DEPOSIT', 4850.00, 'USD', 'Monthly payroll deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3003, 2003, 'WITHDRAW', 86.42, 'USD', 'Grocery store debit card purchase');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3004, 2004, 'WITHDRAW', 142.18, 'USD', 'Electric utility payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3005, 2005, 'DEPOSIT', 250.00, 'USD', 'Cash deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3006, 2006, 'WITHDRAW', 950.00, 'USD', 'Large ATM cash withdrawal');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3007, 2007, 'WITHDRAW', 94.99, 'USD', 'Home internet bill');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3008, 2008, 'WITHDRAW', 215.60, 'USD', 'Monthly auto insurance payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3009, 2009, 'WITHDRAW', 68.75, 'USD', 'Restaurant debit card purchase');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3010, 2010, 'WITHDRAW', 184.32, 'USD', 'Mobile phone and internet bill');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3011, 2011, 'TRANSFER_OUT', 1650.00, 'USD', 3012, 'Monthly rent payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3012, 2012, 'TRANSFER_IN', 1650.00, 'USD', 3011, 'Rent payment received');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3013, 2013, 'TRANSFER_OUT', 450.00, 'USD', 3014, 'Shared household expenses');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3014, 2014, 'TRANSFER_IN', 450.00, 'USD', 3013, 'Household expense reimbursement');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3015, 2015, 'TRANSFER_OUT', 725.00, 'USD', 3016, 'Auto loan payment transfer');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3016, 2016, 'TRANSFER_IN', 725.00, 'USD', 3015, 'Auto loan payment received');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3017, 2017, 'DEPOSIT', 4125.00, 'USD', 'Biweekly payroll deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3018, 2018, 'DEPOSIT', 8500.00, 'USD', 'Large contractor payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3019, 2019, 'DEPOSIT', 675.00, 'USD', 'Weekend event income deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3020, 2020, 'DEPOSIT', 2875.00, 'USD', 'Biweekly payroll deposit');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3021, 2021, 'WITHDRAW', 240.00, 'USD', 'ATM cash withdrawal');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3022, 2022, 'WITHDRAW', 118.45, 'USD', 'Water and gas utility payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3023, 2023, 'WITHDRAW', 1200.00, 'USD', 'Unusually large cash withdrawal');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3024, 2024, 'WITHDRAW', 129.64, 'USD', 'Grocery and household shopping');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3025, 2025, 'WITHDRAW', 245.00, 'USD', 'Monthly auto insurance payment');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3026, 2026, 'TRANSFER_OUT', 2500.00, 'USD', 3027, 'Large family support transfer');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3027, 2027, 'TRANSFER_IN', 2500.00, 'USD', 3026, 'Family support transfer received');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3028, 2028, 'TRANSFER_OUT', 1800.00, 'USD', 3029, 'Large transfer to a new recipient');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, ref_txn_id, notes)
VALUES (3029, 2029, 'TRANSFER_IN', 1800.00, 'USD', 3028, 'Transfer received');
INSERT INTO transactions (txn_id, account_id, txn_type, amount, currency, notes)
VALUES (3030, 2030, 'WITHDRAW', 2200.00, 'USD', 'Large online electronics purchase');

-- Consumer loans
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4001, 1001, 18500.00, 0.0790, 60, DATE '2023-02-15', 'ACTIVE', 14200.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4002, 1002, 32000.00, 0.0690, 72, DATE '2022-06-10', 'ACTIVE', 24100.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4003, 1003, 12500.00, 0.1090, 48, DATE '2024-03-01', 'ACTIVE', 9800.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4004, 1004, 22000.00, 0.0740, 60, DATE '2021-11-20', 'CLOSED', 0.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4005, 1005, 9500.00, 0.1390, 36, DATE '2023-07-05', 'DEFAULT', 7200.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4006, 1006, 28000.00, 0.0650, 72, DATE '2024-02-10', 'ACTIVE', 24600.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4007, 1007, 14500.00, 0.0890, 48, DATE '2022-09-15', 'ACTIVE', 9100.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4008, 1008, 36000.00, 0.0710, 72, DATE '2021-05-12', 'CLOSED', 0.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4009, 1009, 7800.00, 0.1190, 36, DATE '2024-04-01', 'ACTIVE', 6100.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4010, 1010, 27500.00, 0.1490, 60, DATE '2020-08-20', 'DEFAULT', 21800.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4011, 1011, 16500.00, 0.0840, 48, DATE '2022-12-01', 'ACTIVE', 11200.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4012, 1012, 24000.00, 0.0760, 60, DATE '2021-03-15', 'ACTIVE', 15300.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4013, 1013, 8900.00, 0.0950, 36, DATE '2024-06-10', 'ACTIVE', 7200.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4014, 1014, 31000.00, 0.0730, 72, DATE '2020-10-05', 'CLOSED', 0.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4015, 1015, 13500.00, 0.1290, 48, DATE '2022-05-01', 'DEFAULT', 10400.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4016, 1016, 19500.00, 0.0820, 60, DATE '2021-07-12', 'ACTIVE', 12800.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4017, 1017, 28500.00, 0.0780, 72, DATE '2020-09-18', 'ACTIVE', 17200.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4018, 1018, 22000.00, 0.1150, 60, DATE '2022-12-25', 'ACTIVE', 15400.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4019, 1019, 11200.00, 0.0890, 48, DATE '2023-01-10', 'ACTIVE', 7600.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4020, 1020, 17500.00, 0.0940, 60, DATE '2021-11-05', 'ACTIVE', 11900.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4021, 1021, 26000.00, 0.0810, 72, DATE '2020-06-15', 'ACTIVE', 14800.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4022, 1022, 15500.00, 0.0870, 48, DATE '2022-09-01', 'CLOSED', 0.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4023, 1023, 9800.00, 0.0990, 36, DATE '2023-04-20', 'ACTIVE', 6500.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4024, 1024, 33500.00, 0.1050, 72, DATE '2020-02-12', 'DEFAULT', 27900.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4025, 1025, 20500.00, 0.0850, 60, DATE '2021-08-30', 'ACTIVE', 13600.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4026, 1026, 7400.00, 0.0920, 36, DATE '2024-05-01', 'ACTIVE', 5900.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4027, 1027, 28500.00, 0.0790, 72, DATE '2021-12-15', 'ACTIVE', 18400.00);
INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months, start_date, status, balance_outstanding)
VALUES (4028, 1028, 39000.00, 0.0990, 72, DATE '2020-07-07', 'ACTIVE', 31200.00);

-- Selected fraud-alert test examples; routine transactions are not all flagged
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5001, 3006, 'UNUSUAL_CASH_WITHDRAWAL', 'MEDIUM', 'ATM withdrawal is unusually large compared with typical account activity.');
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5002, 3018, 'LARGE_DEPOSIT_REVIEW', 'MEDIUM', 'Contractor payment is substantially larger than the account usual deposits.');
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5003, 3023, 'UNUSUAL_CASH_WITHDRAWAL', 'HIGH', 'Large cash withdrawal requires additional review.');
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5004, 3026, 'LARGE_TRANSFER_REVIEW', 'HIGH', 'Large outgoing transfer to another account requires review.');
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5005, 3028, 'NEW_RECIPIENT_TRANSFER', 'MEDIUM', 'Large transfer to a new recipient requires confirmation.');
INSERT INTO fraud_alerts (alert_id, txn_id, alert_code, severity, description)
VALUES (5006, 3030, 'UNUSUAL_CARD_PURCHASE', 'MEDIUM', 'Large online purchase is outside the account usual purchase range.');

-- AUDIT_LOG starts empty. Banking procedures will create audit rows in later lessons.

COMMIT;
