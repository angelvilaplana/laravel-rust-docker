# Laravel Rust Docker

A ready-to-use template for [Laravel for Rust](https://laravel.com/rust/docs) projects with Docker Compose, React,
TypeScript and Tailwind. Docker is the only requirement: Rust and Node run inside the container.

## Getting started

```sh
./setup.sh
```

The script creates `.env` with random secrets and starts every service. The first build takes a few minutes. Then open
<http://localhost:8000>.

## Commands

| Task | Command |
|---|---|
| Start / stop | `docker compose up -d` / `docker compose down` |
| Follow the logs | `docker compose logs -f app` |
| Run the tests | `docker compose exec app cargo test` |
| Run the migrations | `docker compose exec app cargo run -- migrate` |
| List the routes | `docker compose exec app cargo run -- route:list` |
| Open a SQL console | `docker compose exec db sh -c 'psql -U $POSTGRES_USER $POSTGRES_DB'` |

`docker compose down -v` also deletes the database.

## Services

- `app`: web server, queue worker and Vite, reloaded on every change.
- `scheduler`: the cron replacement. It runs the tasks defined in `src/console/mod.rs`.
- `db`: PostgreSQL.
- `cache`: Valkey, compatible with Redis.

## Configuration

These variables live in `.env`. Run `docker compose up -d` after changing them.

| Variable | Purpose |
|---|---|
| `APP_NAME` | Application name |
| `APP_PORT`, `VITE_PORT` | Host ports. Change them to run several projects at once |

`DB_PASSWORD` is only applied when the database is created. Changing it later does not update an existing database.

## Upgrading Laravel

`Cargo.toml` decides the Laravel version, and the image tag in `compose.yaml` decides the Rust, Node and Laravel CLI
versions that build it. Change both in the same commit.

1. Set the new `laravel-rust` version in `Cargo.toml`.
2. Set the matching [image tag](https://hub.docker.com/r/bezuidenhout/laravel-rust/tags) in `compose.yaml`.
3. Run `docker compose up -d` and `docker compose exec app cargo test`.

Minor versions can contain breaking changes until Laravel for Rust 1.0. Read the
[upgrade guide](https://github.com/laravel/rust-framework/blob/0.x/UPGRADE.md) first.

## Starting a new project from this template

1. Copy the repository into a folder with the new project name.
2. Change `name` under `[package]` in `Cargo.toml`. Keep `app` as the name under `[lib]`.
3. Change `APP_NAME` in `.env.example`.
4. Run `./setup.sh`.

## Contributing

Read the mandatory rules in [AGENTS.md](AGENTS.md) before contributing.

## Credits

Based on the official [Laravel for Rust skeleton](https://github.com/laravel/rust) and the
[docker-laravel-rust](https://github.com/mbezuidenhout/docker-laravel-rust) image, both under the MIT license.
