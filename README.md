# DevRadar 2.0

A developer discovery platform rebuilt as a TypeScript + Java modular monolith, with PostgreSQL/PostGIS and AWS infrastructure managed through Terraform.

## Repository layout
- `apps/web`: Next.js App Router frontend (TypeScript)
- `apps/api`: Spring Boot 3 / Java 21 API
- `infrastructure/terraform`: AWS infrastructure foundations
- `contracts/openapi`: API contract
- `docs`: architecture decisions and development notes

## Requirements
- Node.js 22+
- Java 21
- Maven 3.9+
- Docker + Docker Compose
- Terraform 1.9+

## Local development
1. Copy `.env.example` to `.env` and adjust values.
2. Start PostgreSQL/PostGIS: `docker compose up -d db`
3. Start the API: `cd apps/api && mvn spring-boot:run`
4. Start the web app: `cd apps/web && npm install && npm run dev`

The database migration enables PostGIS and creates the initial identity/profile/technology schema.

## Principles
- Modular monolith; no microservices in the initial release.
- PostgreSQL + PostGIS for proximity search.
- Flyway owns schema changes; Hibernate does not mutate production schema.
- Secrets are injected through environment/Secrets Manager, never committed.
- Public discovery must never expose exact GPS coordinates.
- AWS resources are not provisioned until Terraform is explicitly applied.

## Status
Foundation scaffold. Product features, OAuth exchange, deployment modules and end-to-end flows are incremental milestones.
