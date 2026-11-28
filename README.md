# mci-db1

Local PostgreSQL 17 + pgAdmin setup with Docker Compose. The server comes with two databases:

- `presenceday`: created with the tables and views from `PhysicalModel.sql`.
- `playground`: empty, for your own experiments.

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

Both databases appear under **Databases**. Right-click one and choose **Query Tool** to run SQL against it.

## 4. Stop the containers

```bash
docker compose down
```

Your data is kept and is available again after the next start.

## 5. Reset the databases

The databases are set up only on the very first start. To get back to the initial state (this deletes all your data in both databases):

```bash
docker compose down -v
docker compose up -d
```

To remove only the model's tables and views from `presenceday`, run `DropPhysicalModel.sql` in the Query Tool. Running `PhysicalModel.sql` afterwards creates them again.

## Connection details

| Service    | Address                 | User       | Password   |
|------------|-------------------------|------------|------------|
| PostgreSQL | `localhost:5433`        | `postgres` | `postgres` |
| pgAdmin    | <http://localhost:5050> | –          | –          |

The databases are called `presenceday` and `playground`. Ports and logins can be changed in `.env`; if a port is already in use on your machine, change it there and start again.
