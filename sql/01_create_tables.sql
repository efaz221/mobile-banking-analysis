CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    district VARCHAR(50),
    registration_date DATE
);


CREATE TABLE agents (
    agent_id SERIAL PRIMARY KEY,
    agent_name VARCHAR(100),
    district VARCHAR(50)
);

CREATE TABLE merchants (
    merchant_id SERIAL PRIMARY KEY,
    merchant_name VARCHAR(100),
    category VARCHAR(50)
);

CREATE TABLE transaction_types (
    type_id SERIAL PRIMARY KEY,
    transaction_type VARCHAR(50)
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,

    customer_id INT REFERENCES customers(customer_id),

    agent_id INT REFERENCES agents(agent_id),

    merchant_id INT REFERENCES merchants(merchant_id),

    type_id INT REFERENCES transaction_types(type_id),

    transaction_date TIMESTAMP,

    amount NUMERIC(10,2),

    status VARCHAR(20),

    payment_method VARCHAR(20)
);

