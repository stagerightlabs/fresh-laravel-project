#!/usr/bin/env bash

# Heavily borrowed from Chris Fidao and the "Shipping Docker" course
# https://serversforhackers.com/shipping-docker

# Run from the project root so that docker compose can find its config
cd "$(dirname "$0")" || exit 1

COMPOSE="docker compose"

# If we pass any arguments...
if [ $# -gt 0 ];then

    # Run the artisan console
    if [ "$1" == "art" ] || [ "$1" == "artisan" ]; then
        shift 1
        $COMPOSE exec \
            php \
            php artisan "$@"

    # Run Composer
    elif [ "$1" == "composer" ]; then
        shift 1
        $COMPOSE exec \
            php \
            composer "$@"

    # Run pnpm
    elif [ "$1" == "pnpm" ]; then
        shift 1
        $COMPOSE run --rm \
            node \
            pnpm "$@"

    # Connect to the Postgres CLI
    elif [ "$1" == "psql" ]; then
        shift 1
        $COMPOSE exec \
            --user=postgres \
            postgres \
            psql "$@"

    # Else, pass through to docker compose
    else
        $COMPOSE "$@"
    fi

else
    $COMPOSE ps
fi
