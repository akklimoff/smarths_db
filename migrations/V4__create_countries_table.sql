-- Create countries table with ISO codes
CREATE TABLE countries (
    iso2_code VARCHAR(2) PRIMARY KEY NOT NULL,
    iso3_code VARCHAR(3),
    numeric_code INT,
    official_name VARCHAR(255) NOT NULL,
    common_name VARCHAR(255),
    phone_code VARCHAR(10),
    region VARCHAR(55) NOT NULL
);
