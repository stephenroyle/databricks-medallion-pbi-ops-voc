CREATE CATALOG IF NOT EXISTS ops_report COMMENT 'Universal Bank contact-centre ops lakehouse (synthetic data)';

CREATE SCHEMA IF NOT EXISTS ops_report.bronze COMMENT 'Raw data, as landed. Append-only.';

CREATE SCHEMA IF NOT EXISTS ops_report.silver COMMENT 'Cleaned, typed, deduplicated.';

CREATE SCHEMA IF NOT EXISTS ops_report.gold  COMMENT 'Star schema for reporting.';

-- Landing zone for raw source files

CREATE VOLUME IF NOT EXISTS ops_report.bronze.landing
COMMENT 'Daily CSV/JSON drops from the source generator.';