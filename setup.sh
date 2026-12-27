#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

create_environment_file() {
    local application_key database_password
    application_key="base64:$(openssl rand -base64 32)"
    database_password="$(openssl rand -hex 32)"

    (
        umask 077
        sed -e "s|^APP_KEY=.*|APP_KEY=${application_key}|" \
            -e "s|^DB_PASSWORD=.*|DB_PASSWORD=${database_password}|" \
            .env.example > .env
    )
}

if [[ ! -f .env ]]; then
    create_environment_file
fi

docker compose up --detach --wait
echo "Laravel is running at http://$(docker compose port app 8000)"
