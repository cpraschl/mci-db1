# mci-db1

Local PostgreSQL 17 + pgAdmin setup with Docker Compose, plus the physical model script (`PhysicalModel.sql`).

## 1. Install Docker

- **Windows / macOS:** install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and start it. On Windows, keep the default WSL 2 backend.
- **Linux:** install [Docker Engine](https://docs.docker.com/engine/install/) with the Compose plugin.

Check that it works:

```bash
docker --version
docker compose version
```

## 2. Start the containers

Run this in the repository folder:

```bash
docker compose up -d
```

The first start downloads the images, which takes a few minutes. Check the status with `docker compose ps`.

## 3. Open pgAdmin

1. Open <http://localhost:5050> in your browser. There is no login screen.
2. In the left tree, expand **Servers** and click **presenceday (local)**.
3. Enter the database password `postgres` when asked.

To run the model script, open the **Query Tool** on the `presenceday` database, load `PhysicalModel.sql` and execute it.

## 4. Stop the containers

```bash
docker compose down
```

Your data is kept and is available again after the next start. To delete all data as well, use `docker compose down -v`.

## Connection details

| Service    | Address                 | User       | Password   |
|------------|-------------------------|------------|------------|
| PostgreSQL | `localhost:5433`        | `postgres` | `postgres` |
| pgAdmin    | <http://localhost:5050> | –          | –          |

The database is called `presenceday`. Ports and logins can be changed in `.env`; if a port is already in use on your machine, change it there and start again.
