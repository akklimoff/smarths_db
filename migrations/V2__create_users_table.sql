-- Create users table
CREATE TABLE users (
    id VARCHAR(11) PRIMARY KEY NOT NULL,
    email VARCHAR(95),
    name VARCHAR(55),
    surname VARCHAR(55),
    password VARCHAR(255),
    authority_id VARCHAR(6),
    enabled BOOLEAN NOT NULL,
    CONSTRAINT fk_users_authorities FOREIGN KEY (authority_id) REFERENCES authorities(id)
);
