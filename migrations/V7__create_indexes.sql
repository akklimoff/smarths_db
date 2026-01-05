-- Create indexes for performance optimization

-- Index for vector similarity search using IVFFlat algorithm
CREATE INDEX idx_products_embedding ON products
USING ivfflat (embedding vector_cosine_ops)
WITH (lists = 100);

-- Indexes for foreign key columns to improve join performance
CREATE INDEX idx_products_code_id ON products(code_id);
CREATE INDEX idx_products_company_id ON products(company_id);
CREATE INDEX idx_products_country_of_origin ON products(country_of_origin_iso2_code);
CREATE INDEX idx_companies_headquarters_country ON companies(headquarters_country_iso2_code);
CREATE INDEX idx_users_authority_id ON users(authority_id);
CREATE INDEX idx_codes_parent_code_id ON codes(parent_code_id);
