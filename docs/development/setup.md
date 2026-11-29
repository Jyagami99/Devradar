# Development setup

## Start database

```bash
cp .env.example .env
docker compose up -d db
```

## API

```bash
cd apps/api
mvn spring-boot:run
```

Health check: `http://localhost:8080/api/v1/health`

## Web

```bash
cd apps/web
npm install
npm run dev
```

Web: `http://localhost:3000`
