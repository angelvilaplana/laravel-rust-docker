# Laravel Rust Docker

A Docker Compose base for Laravel for Rust. `bin/setup` generates the application in `app/` with the official installer.

## Mandatory Rules

These rules apply to every contributor and agent, and take precedence over any other guidance, including `app/AGENTS.md` and `app/.agents/skills/`.

- **English only.** Everything in this repository is written in English: code, identifiers, tests, sample data, configuration, error messages, UI text, documentation, commit messages, branches, issues and pull requests. This holds even when the conversation with the user is in another language. Spanish is forbidden.
- **No comments.** Do not write comments in code or configuration files. If something needs explaining, rename it or extract a well-named function, type or constant. Put setup notes and decisions in `README.md`. The only exception is a `///` doc comment on a `#[command]` function or its arguments, because Laravel shows it as the `--help` text.
- **Self-explanatory names.** Variables, functions, types, modules and constants state their purpose in full, without unclear abbreviations.
- **Clear, readable and efficient code.** Keep functions short and focused. Avoid unnecessary allocations, clones and queries: select only the needed data, paginate lists and prevent N+1 queries.
- **Follow each language's best practices.** For Rust: idiomatic ownership and borrowing, errors propagated with `Result` and `?`, no `unwrap` or `expect` outside tests, no `unsafe`, and code that passes `cargo fmt --check` and `cargo clippy --all-targets -- -D warnings`. For TypeScript: strict types, no `any`, and code that passes `npm run check`.

## Project Layout

- `app/` — The Laravel application. Read `app/AGENTS.md` before changing it.
- `bin/` — Scripts for everyday commands.
- `docker/Dockerfile` — Development image with the host user and the Rust linters.
- `compose.yaml` — Services, ports and connection settings.
- `.env.example` — Docker settings copied to `.env` by `bin/setup`.

## Commands

Use the scripts in `bin/`, which run everything inside the containers. Run them from the repository root instead of the commands in `app/AGENTS.md`.

- Start or stop the project: `bin/start`, `bin/stop`
- Run tests: `bin/test` (filter by name, e.g. `bin/test posts`)
- Run app commands: `bin/laravel <command>` (e.g. `bin/laravel route:list`, `bin/laravel migrate`)
- Check formatting, lints and types: `bin/check`
- Format Rust: `bin/cargo fmt`
- Fix frontend lint and formatting: `bin/npm run check:fix`
- Build frontend assets: `bin/npm run build` (or `bin/npm run build:ssr` for SSR)
