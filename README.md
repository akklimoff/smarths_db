# SmartHS Database

PostgreSQL database with pgvector extension for the SmartHS AI-powered product classification system.

## Overview

This database stores:
- **Hierarchical HS Codes**: 21 sections + 97 detailed codes (2020 version)
- **Countries**: 250 countries with ISO codes
- **Companies**: Manufacturer/brand information
- **Products**: Product data with 384-dimensional vector embeddings for AI similarity search
- **Users & Authorities**: Authentication and authorization data (prepared for future use)

## Schema

### Tables

1. **authorities** - User roles (id, role)
2. **users** - User accounts (id, email, name, surname, password, authority_id, enabled)
3. **codes** - Hierarchical HS classification codes (id, published_year, description, parent_code_id)
4. **countries** - ISO country codes (iso2_code, iso3_code, numeric_code, official_name, common_name, phone_code, region)
5. **companies** - Company information (id, official_name, headquarters_country_iso2_code)
6. **products** - Products with embeddings (id, official_name, company_id, code_id, country_of_origin_iso2_code, embedding)

### Relationships

```
authorities ← users

codes (self-referencing)
  ↑
products → companies → countries
  ↓
countries
```

## Technology

- **Database**: PostgreSQL (ankane/pgvector image)
- **Migration Tool**: Flyway (SQL-based migrations)
- **Vector Extension**: pgvector for 384-dimensional embeddings
- **Vector Index**: IVFFlat with cosine similarity

## Quick Start

### 1. Start Database

```bash
# Set database password
export DB_PASSWORD=your_secure_password

# Start PostgreSQL with pgvector
docker-compose up -d

# Check status
docker-compose ps
```

### 2. Connect to Database

```bash
# Using psql
docker exec -it smarths-postgres psql -U postgres -d smarths

# Using connection string
postgresql://postgres:your_password@localhost:5432/smarths
```

### 3. Verify Setup

```sql
-- Check pgvector extension
SELECT * FROM pg_extension WHERE extname = 'vector';

-- Count tables
SELECT count(*) FROM information_schema.tables
WHERE table_schema = 'public';
-- Should return: 6

-- Check HS sections
SELECT count(*) FROM codes WHERE parent_code_id IS NULL;
-- Should return: 21

-- Check detailed HS codes
SELECT count(*) FROM codes WHERE parent_code_id IS NOT NULL;
-- Should return: 97

-- Check countries
SELECT count(*) FROM countries;
-- Should return: 250

-- Check vector index
SELECT indexname FROM pg_indexes
WHERE tablename = 'products' AND indexname LIKE '%embedding%';
-- Should return: idx_products_embedding
```

## Migrations

Migrations are managed by Flyway and located in `/migrations`:

- **V1__create_authorities_table.sql** - User roles
- **V2__create_users_table.sql** - User accounts
- **V3__create_codes_table.sql** - HS codes (hierarchical)
- **V4__create_countries_table.sql** - Country data
- **V5__create_companies_table.sql** - Company information
- **V6__create_products_table.sql** - Products with vector embeddings
- **V7__create_indexes.sql** - Performance indexes (including vector index)
- **V8__seed_data.sql** - Seed data (21 sections + 97 codes + 250 countries)

## Development

### Run Migrations Manually

If you need to run migrations manually (they normally run automatically):

```bash
# Example using Flyway CLI
flyway migrate \
  -url=jdbc:postgresql://localhost:5432/smarths \
  -user=postgres \
  -password=your_password \
  -locations=filesystem:./migrations
```

### Reset Database

```bash
# Stop and remove containers with volumes
docker-compose down -v

# Start fresh
docker-compose up -d
```

### Backup Database

```bash
# Backup
docker exec smarths-postgres pg_dump -U postgres smarths > backup.sql

# Restore
docker exec -i smarths-postgres psql -U postgres smarths < backup.sql
```

## Environment Variables

- `DB_PASSWORD` - PostgreSQL password (default: postgres)

## Ports

- **5432** - PostgreSQL (mapped to host)

## Data

### HS Codes

The database includes the 2020 version of Harmonized System (HS) codes:
- **21 sections** (Раздел I-XXI) covering all product categories
- **97 detailed codes** (01-97) organized by section

### Countries

250 countries with complete information:
- ISO 2-letter and 3-letter codes
- Numeric codes
- Official and common names
- Phone codes
- Regions (Asia, Europe, Africa, Americas, Oceania, Antarctica)

## Notes

- The pgvector extension is automatically enabled via `/init/00_extensions.sql`
- The vector index uses IVFFlat algorithm optimized for cosine similarity
- All foreign keys have corresponding indexes for query performance
- The `embedding` column in `products` table stores 384-dimensional vectors from SentenceTransformer model

## Troubleshooting

### Container won't start
```bash
# Check logs
docker-compose logs postgres

# Common issues:
# - Port 5432 already in use
# - Insufficient permissions on volumes
```

### Migrations not applying
```bash
# Check if init scripts ran
docker exec smarths-postgres ls -la /docker-entrypoint-initdb.d

# Verify pgvector extension
docker exec smarths-postgres psql -U postgres -d smarths -c "SELECT * FROM pg_extension;"
```

### Connection refused
```bash
# Wait for health check
docker-compose ps

# Check if postgres is ready
docker exec smarths-postgres pg_isready -U postgres
```

## License

Part of the SmartHS project.
