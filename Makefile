.PHONY: infra-up infra-down api-test api-package web-install web-build
infra-up:
	docker compose up -d db
infra-down:
	docker compose down
api-test:
	cd apps/api && mvn test
api-package:
	cd apps/api && mvn -DskipTests package
web-install:
	cd apps/web && npm install
web-build:
	cd apps/web && npm run build
