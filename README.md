# Student Information System

An individual System Programming project. This C++17 command-line application stores student records in PostgreSQL and uses Docker, Make, and Bash to build and run.

## Quick start

From the repository root on Ubuntu with Docker installed and running:

```bash
cp -n .env.example .env
./scripts/start.sh list
```

The startup script starts PostgreSQL, applies the database schema, builds the application, and runs the requested command. Student records persist in the `sis-data` Docker volume.

## Student commands

```bash
./scripts/start.sh add S001 Lina Martin Informatique lina@example.com
./scripts/start.sh list
./scripts/start.sh update S001 Lina Martin Mathematiques lina@example.com
./scripts/start.sh delete S001
```

The application rejects blank fields, invalid email formats, and duplicate student IDs. It also reports PostgreSQL connection failures.

## Integration test

```bash
bash scripts/test-crud.sh
```

The test checks add, list, update, and delete with a temporary record. GitHub Actions runs this test on pull requests to `develop` and `main`.

## Database reset

`./scripts/reset.sh --reset` deletes all student records in the `sis-data` volume and recreates the database.

## Docker Hub

The initial public image, `v0.1`, was built for `linux/arm64`.

```bash
docker pull douaeelkharrat/sis-project-app:v0.1
```

[Docker Hub image tags](https://hub.docker.com/r/douaeelkharrat/sis-project-app/tags)
