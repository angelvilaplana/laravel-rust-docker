# Laravel Rust Docker

A minimal Docker Compose base for local development of [Laravel for Rust](https://laravel.com/rust/docs) projects. The
official Laravel installer creates your application in `app/`, and Rust and Node run inside the container.

## Requirements

- Linux, macOS or Windows with WSL 2
- [Git](https://git-scm.com/downloads)
- [Docker](https://docs.docker.com/get-started/get-docker/) with Docker Compose 2 or later
- OpenSSL

## Quick start

Select **Use this template** on GitHub to create your own repository, then clone it and run:

```sh
bin/setup
```

To try it without creating a repository:

```sh
git clone https://github.com/angelvilaplana/laravel-rust-docker.git
cd laravel-rust-docker
bin/setup
```

Then open <http://localhost:8000>. The first build takes a few minutes.

`bin/setup` creates what is missing and never replaces an existing application or `.env` file. If port 8000 or 5173 is
in use, change `APP_PORT` or `VITE_PORT` in `.env` and run `bin/start`.

## Version control

Keep Docker and your application in one repository, with Git in the root folder. After the first `bin/setup`, commit
`app/`:

```sh
git add app
git commit -m "Create Laravel application"
```

Anyone who clones your project only needs to run `bin/setup`.

If your application needs its own repository, add `/app/` to the root `.gitignore` and run `git init` inside `app/`.

## Commands

| Command | Purpose |
|---|---|
| `bin/setup` | Create what is missing, build the image and start the project |
| `bin/start` | Start every service |
| `bin/stop` | Stop every service and keep the data |
| `bin/restart` | Stop and start every service, applying `.env` changes |
| `bin/status` | Show the state of every service |
| `bin/logs [service]` | Follow the logs |
| `bin/bash` | Open a shell in the application container |
| `bin/laravel <command>` | Run a Laravel command, such as `bin/laravel migrate` |
| `bin/cargo <command>` | Run Cargo, such as `bin/cargo add uuid` |
| `bin/npm <command>` | Run npm, such as `bin/npm install` |
| `bin/test [filter]` | Run the tests |
| `bin/check` | Check formatting, lints and types for Rust and TypeScript |
| `bin/db` | Open a PostgreSQL console |

Deleting the project folder keeps its database, and cloning it again into a folder with the same name reuses it. To
start from scratch, run this in the project folder. It permanently deletes the project's database:

```sh
docker compose down -v
```

## Services

- `app`: web server, queue worker and Vite, reloaded on every change.
- `scheduler`: the cron replacement. It runs the tasks defined in `app/src/console/mod.rs`.
- `db`: PostgreSQL.
- `cache`: Valkey, compatible with Redis.

## Configuration

The root `.env` configures Docker. Run `bin/restart` after changing it.

| Variable | Purpose |
|---|---|
| `USER_ID`, `GROUP_ID` | Owner of the files created in the container. Run `bin/setup` after changing them |
| `APP_PORT`, `VITE_PORT` | Host ports. Change them to run several projects at once |
| `DB_USERNAME`, `DB_PASSWORD`, `DB_DATABASE` | Database credentials, only applied when the database is created |

`app/.env` configures Laravel. Compose overrides its `APP_URL`, `DATABASE_URL` and `REDIS_URL`.

## Upgrading Laravel

New projects use the latest Laravel version. To upgrade an existing one:

1. Read the [upgrade guide](https://github.com/laravel/rust-framework/blob/0.x/UPGRADE.md).
2. Set the new `laravel-rust` version in `app/Cargo.toml`.
3. If it needs newer tools, set a newer [image tag](https://hub.docker.com/r/bezuidenhout/laravel-rust/tags) in
   `docker/Dockerfile`.
4. Run `bin/setup`, `bin/test` and `bin/check`.

## Contributing

Issues and pull requests are welcome. This project is a minimal base, so please keep application code out of it.

1. Fork the repository and create a branch.
2. Write everything in English, and use clear names instead of code comments.
3. Run `bin/setup`, `bin/check` and `bin/test`.
4. Open a pull request that explains what changes and why, without the generated `app/` folder.

## Credits

Built on the [docker-laravel-rust](https://github.com/mbezuidenhout/docker-laravel-rust) image.
