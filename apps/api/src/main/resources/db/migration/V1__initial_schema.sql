CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE users (
    id UUID PRIMARY KEY,
    identity_provider VARCHAR(30) NOT NULL,
    provider_user_id VARCHAR(120) NOT NULL,
    github_username VARCHAR(80),
    email VARCHAR(320),
    display_name VARCHAR(120),
    avatar_url TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_users_provider_identity UNIQUE (identity_provider, provider_user_id)
);

CREATE TABLE developer_profiles (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    bio VARCHAR(500),
    location GEOGRAPHY(POINT, 4326),
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    location_visible BOOLEAN NOT NULL DEFAULT FALSE,
    location_precision VARCHAR(20) NOT NULL DEFAULT 'CITY',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT chk_location_precision CHECK (location_precision IN ('CITY', 'APPROXIMATE'))
);

CREATE INDEX idx_developer_profiles_location_gist ON developer_profiles USING GIST (location);

CREATE TABLE technologies (
    id UUID PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(60),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE developer_technologies (
    developer_profile_id UUID NOT NULL REFERENCES developer_profiles(id) ON DELETE CASCADE,
    technology_id UUID NOT NULL REFERENCES technologies(id) ON DELETE RESTRICT,
    proficiency VARCHAR(20) NOT NULL,
    experience_years NUMERIC(4,1),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (developer_profile_id, technology_id),
    CONSTRAINT chk_proficiency CHECK (proficiency IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED', 'EXPERT')),
    CONSTRAINT chk_experience_years CHECK (experience_years IS NULL OR experience_years >= 0)
);

CREATE INDEX idx_developer_technologies_technology ON developer_technologies (technology_id);
