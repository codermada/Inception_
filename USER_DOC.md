## Services Provided by the Stack

* **MariaDB** – Database manager providing SQL-based data storage and management.
* **WordPress** – Website builder that interacts with the MariaDB database.
* **Nginx** – Web server that serves the WordPress site and handles HTTP requests.

---

## Prerequisites

* Linux environment (Debian recommended) with **apt** installed.
* Docker and Docker Compose installed:

```bash
apt update
apt install docker.io docker-compose
```

> You should be familiar with **Docker**, **Docker Compose**, and using the Linux terminal.

---

## Configuration Files

You must provide a `.env` file in `./srcs/` with at least the following fields, corresponding to the MariaDB setup:

```ini
DB_ROOT_PASSWORD=rootpw
DB_PASSWORD=dbpw
DB_USER=username
DB_NAME=db_name
DB_HOST=mariadb:3306
```

> **Note:** Keep `.env` files secure and do not commit them to public repositories.

---

## Building and Running the Containers

A **Makefile** is included in the project root to simplify Docker commands.

### Common Makefile Commands

| Target          | Command              | Description                                                        |
| --------------- | -------------------- | ------------------------------------------------------------------ |
| `all`           | `make all`           | Default target; builds and starts all containers in detached mode. |
| `build`         | `make build`         | Builds Docker images for all services without using cache.         |
| `up`            | `make up`            | Starts all containers in detached mode.                            |
| `down`          | `make down`          | Stops all containers and removes unused Docker objects.            |
| `clean`         | `make clean`         | Stops containers, removes volumes, and deletes all service images. |
| `run-mariadb`   | `make run-mariadb`   | Opens a Bash shell inside the MariaDB container.                   |
| `run-wordpress` | `make run-wordpress` | Opens a Bash shell inside the WordPress container.                 |
| `run-nginx`     | `make run-nginx`     | Opens a Bash shell inside the Nginx container.                     |

---

### Typical Workflow

1. **Build all images:**

```bash
make build
```

2. **Start all services:**

```bash
make up
```

3. **Access service containers interactively:**

```bash
make run-mariadb
make run-wordpress
make run-nginx
```

4. **Stop containers:**

```bash
make down
```

5. **Clean containers, volumes, and images completely:**

```bash
make clean
```

---

## Accessing the Website and Administration Panel

* Website: `https://toloandr.42.fr`

  * You can also use your own domain by modifying `server_name` in `nginx.conf`.
* Admin Panel: `https://toloandr.42.fr/wp-admin`

  * Credentials are set during the WordPress installation process.

---

## Data Persistence

* The host folders `~/data/wordpress` and `~/data/mariadb` must exist outside the containers.
* These folders are linked to the containers’ persistent storage via Docker volumes.

---

## Final Check

To verify that all services are running:

```bash
docker ps
```

* You should see 3 containers running with the names **mariadb**, **wordpress**, and **nginx**.

---

## Notes

* For more detailed information about setup, configuration, and development, refer to **DEV_DOC.md**.
* Ensure you are comfortable with **Linux commands**, **Docker**, and **Docker Compose** for managing the stack.

---
