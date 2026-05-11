#!/bin/bash

create_dir() {
    if [ ! -d "$1" ]; then
        mkdir -p "$1"
        echo "Created directory: $1"
    elif [ "$(ls -A "$1")" ]; then
        echo "Directory $1 is not empty. Skipping creation."
    else
        echo "Directory $1 is empty. Skipping creation."
    fi
}

create_dir ~/data/mariadb
create_dir ~/data/wordpress
create_dir ~/data/bonus/mariadb
create_dir ~/data/bonus/wordpress
create_dir ~/data/bonus/adminer