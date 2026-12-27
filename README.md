# Laravel Rust Docker

A minimal base for local development of [Laravel for Rust](https://laravel.com/rust/docs) projects with Docker Compose,
React, TypeScript and Tailwind. Rust and Node run inside the container.

## Requirements

- Linux, macOS or Windows with WSL 2
- [Git](https://git-scm.com/downloads)
- [Docker](https://docs.docker.com/get-started/get-docker/) with Docker Compose 2 or later
- OpenSSL

## Quick start

```sh
git clone https://github.com/angelvilaplana/laravel-rust-docker.git
cd laravel-rust-docker
bin/setup
```

Then open <http://localhost:8000>. The first build takes a few minutes.

`bin/setup` creates `.env` with random secrets and your user and group IDs, builds the image and starts every service.
If port 8000 or 5173 is in use, change `APP_PORT` or `VITE_PORT` in `.env` and run `bin/start`.

## Commands

| Command | Purpose |
|---|---|
| `bin/setup` | Create `.env` if it is missing, build the image and start the project |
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

## Services

- `app`: web server, queue worker and Vite, reloaded on every change.
- `scheduler`: the cron replacement. It runs the tasks defined in `src/console/mod.rs`.
- `db`: PostgreSQL.
- `cache`: Valkey, compatible with Redis.

## Configuration

These variables live in `.env`. Run `bin/restart` after changing them.

| Variable | Purpose |
|---|---|
| `APP_NAME` | Application name |
| `APP_PORT`, `VITE_PORT` | Host ports. Change them to run several projects at once |
| `USER_ID`, `GROUP_ID` | Owner of the files created in the container. Run `bin/setup` after changing them |

`DB_PASSWORD` is only applied when the database is created. Changing it later does not update an existing database.

## Upgrading Laravel

`Cargo.toml` decides the Laravel version, and the image tag in `docker/Dockerfile` decides the Rust, Node and Laravel
CLI versions that build it. Change both in the same commit.

1. Set the new `laravel-rust` version in `Cargo.toml`.
2. Set the matching [image tag](https://hub.docker.com/r/bezuidenhout/laravel-rust/tags) in `docker/Dockerfile`.
3. Run `bin/setup`, `bin/test` and `bin/check`.

Minor versions can contain breaking changes until Laravel for Rust 1.0. Read the
[upgrade guide](https://github.com/laravel/rust-framework/blob/0.x/UPGRADE.md) first.

## Starting a new project from this template

1. Copy the repository into a folder with the new project name.
2. Change `name` under `[package]` in `Cargo.toml`. Keep `app` as the name under `[lib]`.
3. Change `APP_NAME` in `.env.example`.
4. Run `bin/setup`.

## Contributing

Issues and pull requests are welcome. This project is a minimal base, so please keep application features out of it.

1. Fork the repository and create a branch.
2. Write everything in English, and use clear names instead of code comments.
3. Run `bin/check` and `bin/test`.
4. Open a pull request that explains what changes and why.

## Credits

Based on the official [Laravel for Rust skeleton](https://github.com/laravel/rust) and the
[docker-laravel-rust](https://github.com/mbezuidenhout/docker-laravel-rust) image, both under the MIT license.
