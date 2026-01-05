-- Create codes table for hierarchical HS (Harmonized System) codes
CREATE TABLE codes (
    id VARCHAR(55) PRIMARY KEY NOT NULL,
    published_year INT,
    description VARCHAR(1255) NOT NULL,
    parent_code_id VARCHAR(55),
    CONSTRAINT fk_parent_code FOREIGN KEY (parent_code_id) REFERENCES codes(id)
);
