# Flask + PostgreSQL on Render (GHCR + GitHub Actions)

3-tier app from Module 1 (HTML page, Flask, PostgreSQL), deployed to Render with a CI/CD pipeline:

```
git push -> GitHub Actions -> build linux/amd64 image -> push to GHCR -> POST Render Deploy Hook -> Render pulls the image
```

## Files

| File | Purpose |
|---|---|
| `app.py` | Flask app. Uses `DATABASE_URL` on Render, `DB_*` variables locally |
| `templates/index.html` | Web page |
| `Dockerfile` | App image; listens on `$PORT` (default 5000) |
| `schema.sql` | Database initialization (run from VS Code with the External Database URL) |
| `.github/workflows/deploy.yml` | Build, push to GHCR, trigger Render deploy |

## Render setup

1. **PostgreSQL**: New > Postgres (Free). Copy the *External Database URL* into the VS Code PostgreSQL extension and run `schema.sql`.
2. **Web Service**: New > Web Service > Existing Image > `ghcr.io/<owner>/<repo-name>:latest`.
   - Auto-Deploy: **Off**
   - Environment variable `DATABASE_URL` = the database's *Internal Database URL*
   - Settings > Deploy Hook: copy the URL.

## GitHub setup

1. Settings > Actions > General > Workflow permissions: **Read and write**.
2. Settings > Secrets and variables > Actions: add `RENDER_DEPLOY_HOOK_URL`.
3. Push to `main` (or run the workflow manually).

## Run locally

```powershell
docker network create app-net
docker run -d --name postgres-db --network app-net -e POSTGRES_DB=appdb -e POSTGRES_USER=appuser -e POSTGRES_PASSWORD=apppass postgres:16
docker build -t flask-app .
docker run -d --name flask-app --network app-net -e DATABASE_URL=postgresql://appuser:apppass@postgres-db:5432/appdb -p 5000:5000 flask-app
```
