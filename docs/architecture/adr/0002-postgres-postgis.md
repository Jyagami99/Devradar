# ADR 0002: PostgreSQL + PostGIS

Status: Accepted

## Decision
Use PostgreSQL as the system of record and PostGIS geography types for proximity discovery. Use GiST indexes and `ST_DWithin` for radius filtering.

## Privacy
Coordinates are sensitive personal data. Location must be opt-in, visibility separately configurable, and public responses must not expose raw coordinates.
