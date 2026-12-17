# Student Information System User Manual

Run these commands from the project directory after following the [installation guide](INSTALL.md).

## Manage student records

```bash
./scripts/start.sh add S001 Lina Martin Informatique lina@example.com
./scripts/start.sh list
./scripts/start.sh update S001 Lina Martin "Computer Engineering" lina@example.com
./scripts/start.sh delete S001
```

Use a unique student ID when adding a record. To update a record, supply its ID and all four fields again. Put quotes around values that contain spaces. The `delete` command removes the record for the specified ID.

## Troubleshooting

- `Student ID already exists.` Use a new ID to add a record, or use `update` to edit the existing record.
- `Student not found.` Run `list` and verify the ID before retrying.
- `Student fields must not be blank.` Supply a value for every field.
- `Invalid email address.` Check that the address has exactly one `@`, text on both sides, and no spaces.
- If the app cannot connect to PostgreSQL, check that Docker is running and that the database settings in `.env` are correct.

## Reset the database

`./scripts/reset.sh --reset` permanently deletes all student records and recreates the database. Use it only when you intend to start with an empty database.
