## Services Provided by the Stack

* **MariaDB** – Database manager providing SQL-based data storage and management.
* **WordPress** – Website builder that interacts with the database.
* **Nginx** – Web server that serves the WordPress site and handles HTTP requests.

---

## Prerequisites

* Linux environment (Debian recommended) with **apt** installed.
* Docker and Docker Compose installed:

```bash
sudo apt update
sudo apt install docker.io docker-compose
sudo usermod -aG docker $(whoami)
sudo reboot
```
* Ensure the folders `~/data/wordpress` and `~/data/mariadb` exist on the host machine.
* And verify hostname on /etc/hosts to have
```ini
127.0.0.1 toloandr.42.fr
```

> You should be familiar with **Docker** and **Docker Compose**.

---

## Configuration Files

You must provide a `.env` file in `./srcs/` with at least the following fields. These correspond to the MariaDB database setup:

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
| `all`           | `make all`           | Default target; builds and runs all containers in detached mode.   |
| `build`         | `make build`         | Builds Docker images for all services without using cache.         |
| `up`            | `make up`            | Starts all containers in detached mode.                            |
| `down`          | `make down`          | Stops containers and removes unused Docker objects.                |
| `clean`         | `make clean`         | Stops containers, removes volumes, and deletes all service images. |
| `re`            | `make re`            | Stops containers, rebuilds images, and restarts the stack.         |
| `logs`          | `make logs`          | Follows real-time logs of all running containers.                  |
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

3. **Follow logs:**

```bash
make logs
```

4. **Access service containers interactively:**

```bash
make run-mariadb
make run-wordpress
make run-nginx
```

5. **Stop containers:**

```bash
make down
```

6. **Remove containers, volumes, and images completely:**

```bash
make clean
```

7. **Rebuild and restart all containers:**

```bash
make re
```

---

## Accessing the Website and Admin Panel

* Website: `https://toloandr.42.fr`

  * You can also use your own domain by modifying `server_name` in `nginx.conf`.
* Admin Panel: `https://toloandr.42.fr/wp-admin`

  * Credentials are set during the WordPress installation process.

---

## Managing Volumes

Volumes are defined in `docker-compose.yml`:

```yaml
volumes:
  wordpress:
    name: wordpress
    driver: local
    driver_opts:
      device: ~/data/wordpress
      o: bind
      type: none
  mariadb:
    name: mariadb
    driver: local
    driver_opts:
      device: ~/data/mariadb
      o: bind
      type: none
```

* The **device** field specifies the host folder that is mounted into the container.
* Each service uses volumes like this:

```yaml
volumes:
  - mariadb:/var/lib/mysql
```

* Here, `mariadb` is the volume name, and `/var/lib/mysql` is the container path linked to the mounted volume.

---

## Data Persistence

* Ensure the folders `~/data/wordpress` and `~/data/mariadb` exist on the host.
* You can modify the host paths by changing the `device` field in `docker-compose.yml`.
* To check mounted volumes:

```bash
docker volume ls
```

---

## Notes

* This project assumes familiarity with **Linux terminal commands** and managing Docker containers.
* Containers are isolated; changes inside containers persist only if linked to volumes.
* Makefile simplifies repetitive Docker commands, ensuring consistent builds and deployments.

---