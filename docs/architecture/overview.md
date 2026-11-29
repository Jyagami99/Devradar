# Architecture overview

DevRadar 2.0 starts as a modular monolith.

- Web: Next.js + TypeScript.
- API: Java 21 + Spring Boot.
- Persistence: PostgreSQL with PostGIS.
- Schema lifecycle: Flyway migrations; Hibernate uses `validate`.
- Local dependencies: Docker Compose.
- Cloud target: AWS ECS Fargate, ECR, RDS PostgreSQL/PostGIS, ALB, Secrets Manager and CloudWatch.
- Infrastructure as Code: Terraform.

The browser should not receive database credentials or internal service credentials. The intended authentication flow is Auth.js GitHub OAuth in the web application, followed by a server-side BFF session check and short-lived signed internal token for API calls. The private signing key must remain server-side and be stored in AWS Secrets Manager in deployed environments.

Geolocation is opt-in. Exact coordinates are never returned by public discovery endpoints. The API should return approximate location labels and distance bands only where appropriate.
