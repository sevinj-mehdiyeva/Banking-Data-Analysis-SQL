CREATE TABLE customers (
    customer_id  NUMBER PRIMARY KEY,
    full_name    VARCHAR2(100) NOT NULL,
    city         VARCHAR2(50),
    segment      VARCHAR2(20) CHECK (segment IN ('Mass', 'Affluent', 'VIP')),
    created_at   DATE NOT NULL
);

CREATE TABLE cards (
    card_id      NUMBER PRIMARY KEY,
    customer_id  NUMBER NOT NULL REFERENCES customers(customer_id),
    card_type    VARCHAR2(20) CHECK (card_type IN ('Debit', 'Credit')),
    credit_limit NUMBER(12, 2),
    status       VARCHAR2(20) CHECK (status IN ('Active', 'Blocked'))
);

CREATE TABLE transactions (
    txn_id            NUMBER PRIMARY KEY,
    card_id           NUMBER NOT NULL REFERENCES cards(card_id),
    txn_date          DATE NOT NULL,
    amount            NUMBER(12, 2) NOT NULL,
    merchant_category VARCHAR2(40),
    status            VARCHAR2(20) CHECK (status IN ('Approved', 'Declined')),
    channel           VARCHAR2(20) CHECK (channel IN ('POS', 'Online', 'ATM'))
);
