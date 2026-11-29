# ADR 0001: Modular monolith

Status: Accepted

## Context
The product is being rebuilt with a small initial scope and a single engineering owner. Microservices would add deployment, networking and operational overhead before independent scaling boundaries exist.

## Decision
Use one Spring Boot deployable organized by business modules and ports/adapters. Keep module boundaries explicit and avoid cross-module persistence coupling.

## Consequences
Simpler local development and deployment. Modules can be extracted later only when a measurable scaling or ownership need exists.
