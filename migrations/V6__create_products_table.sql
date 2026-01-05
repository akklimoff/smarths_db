-- Create products table with vector embeddings for AI similarity search
CREATE TABLE products (
    id VARCHAR(255) PRIMARY KEY NOT NULL,
    official_name VARCHAR(255),
    company_id VARCHAR(255) NOT NULL,
    code_id VARCHAR(55) NOT NULL,
    country_of_origin_iso2_code VARCHAR(255),
    embedding vector(384),
    CONSTRAINT fk_products_companies FOREIGN KEY (company_id) REFERENCES companies(id),
    CONSTRAINT fk_products_codes FOREIGN KEY (code_id) REFERENCES codes(id),
    CONSTRAINT fk_products_countries FOREIGN KEY (country_of_origin_iso2_code) REFERENCES countries(iso2_code)
);
