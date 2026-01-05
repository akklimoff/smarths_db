-- Create companies table
CREATE TABLE companies (
    id VARCHAR(255) PRIMARY KEY NOT NULL,
    official_name VARCHAR(255),
    headquarters_country_iso2_code VARCHAR(255),
    CONSTRAINT fk_companies_countries FOREIGN KEY (headquarters_country_iso2_code) REFERENCES countries(iso2_code)
);
