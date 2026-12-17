# Installation

## Prerequisites

- Ubuntu with Git and Docker Engine installed.
- A running Docker daemon and permission to run Docker commands with `sudo`.
- Internet access for the first build, which downloads the base images and packages.

## Get the project

```bash
git clone https://github.com/douaeelk/student-information-system.git
cd student-information-system
```

## Configure and start

```bash
cp -n .env.example .env
./scripts/start.sh list
```

The `.env` file configures the PostgreSQL connection. Keep local credentials in `.env` and out of Git.

The startup script starts PostgreSQL, applies the schema, builds the app, and lists the student records. A fresh database displays the column headings with no student rows.

## Verify the installation

```bash
bash scripts/test-crud.sh
```

A successful run ends with `CRUD integration test passed.`
