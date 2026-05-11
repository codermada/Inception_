*This project has been created as part of the 42 curriculum by toloandr.*

# Description
This stack contains:
- **mariadb** : a database manager, it provides data management with a language SQL.
- **wordpress**: a website builder, that interacts with the database.
- **nginx**: a web server that serves the website.

---

## Docker usage

This project uses **Docker** and **Docker Compose** to manage services for MariaDB, WordPress, and Nginx. The included `Makefile` provides convenient commands to build, run, manage, and clean the Docker containers.

- prerequisites
Linux environement (debian) installed properly with all required system tools like **apt**, **make** installed.


Then:
```bash
apt update
apt install docker.io docker-compose
```

- Makefile Commands

The Makefile defines several targets to simplify Docker workflow:

| Target          | Command              | Description                                                                                   |
| --------------- | -------------------- | --------------------------------------------------------------------------------------------- |
| `all`           | `make all`           | Default target; starts all services in detached mode.                                         |
| `build`         | `make build`         | Builds Docker images for all services using `docker-compose build` with `--no-cache`.         |
| `up`            | `make up`            | Starts all services in detached mode (`-d`).                                                  |
| `down`          | `make down`          | Stops all containers and removes unused Docker objects using `docker system prune -a`.        |
| `logs`          | `make logs`          | Follows logs of all running containers for real-time monitoring.                              |
| `clean`         | `make clean`         | Stops containers, removes volumes, and deletes all service images.                            |
| `run-mariadb`   | `make run-mariadb`   | Opens a Bash shell inside the running MariaDB container.                                      |
| `run-wordpress` | `make run-wordpress` | Opens a Bash shell inside the running WordPress container.                                    |
| `run-nginx`     | `make run-nginx`     | Opens a Bash shell inside the running Nginx container.                                        |
| `re`            | `make re`            | Rebuilds all services by stopping containers, rebuilding images, and starting services again. |

---

- Typical Workflow

1. **Build all images**:

```bash
make build
```

2. **Start all services**:

```bash
make up
```

3. **Check service logs**:

```bash
make logs
```

4. **Access a service container**:

```bash
make run-mariadb
make run-wordpress
make run-nginx
```

5. **Stop and remove containers**:

```bash
make down
```

6. **Clean up everything including images and volumes**:

```bash
make clean
```

7. **Rebuild and restart everything**:

```bash
make re
```

- Notes

* The Makefile uses `docker-compose -f ./srcs/docker-compose.yml` for all commands, ensuring consistent paths.
* Using **Makefile targets** simplifies repetitive Docker commands and ensures all services run with correct configurations.
* Volumes are used for persistent storage, so database and WordPress data are preserved unless `clean` is run.

---

## Sources Included
---

| Path                                  | Description                                                                                                |
| ------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `./`                                  | Root directory containing the **Makefile** and the `srcs` folder for all service sources.                  |
| `./srcs`                              | Main source folder containing the **docker-compose.yml** file and service-specific `requirements` folder.  |
| `./srcs/requirements`                 | Contains directories for each service: `mariadb`, `nginx`, and `wordpress`.                                |
| `./srcs/requirements/mariadb`         | Contains the **Dockerfile** to build the MariaDB container and a `tools` folder with automation scripts.   |
| `./srcs/requirements/mariadb/tools`   | Contains `script.sh`, which sets up or configures MariaDB.                                                 |
| `./srcs/requirements/nginx`           | Contains the **Dockerfile** to build the Nginx container and a `conf` folder with configuration files.     |
| `./srcs/requirements/nginx/conf`      | Contains `nginx.conf`, the configuration file for the Nginx service.                                       |
| `./srcs/requirements/wordpress`       | Contains the **Dockerfile** to build the WordPress container and a `tools` folder with automation scripts. |
| `./srcs/requirements/wordpress/tools` | Contains `script.sh`, which sets up or configures WordPress.                                               |


## Main Design Choices

- Containerization: All services are containerized for portability and consistency.
- docker-compose: Chosen for managing multi-service architecture easily.
- Volumes: Used for persistent data storage to prevent data loss when containers are recreated.
- Environment Variables: Used for configuration and sensitive data management.
- Bridge Network: Default Docker network is used for isolated service communication.

## Virtual Machines vs Docker

| Feature            | Virtual Machines (VMs)                                                                        | Docker (Containers)                                                                               |
| ------------------ | --------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| **Architecture**   | Each VM runs a full guest operating system on top of a hypervisor (e.g., VMware, VirtualBox). | Containers share the host OS kernel; each container runs in an isolated user-space.               |
| **Resource Usage** | High. VMs require memory, CPU, and storage for the full OS in addition to the application.    | Lightweight. Containers share the host OS, so they use far fewer resources.                       |
| **Startup Time**   | Slow. Booting a VM can take tens of seconds to minutes.                                       | Fast. Containers start in seconds because they don’t boot an OS.                                  |
| **Isolation**      | Strong. Each VM is fully isolated from the host and other VMs.                                | Moderate. Containers are isolated via namespaces and cgroups, but share the kernel with the host. |
| **Portability**    | VMs are portable but often large in size due to full OS images.                               | Containers are highly portable. Images are small and can run on any host with Docker installed.   |
| **Maintenance**    | Requires OS updates and patching inside each VM.                                              | Only the host OS needs maintenance; containers inherit the host kernel.                           |
| **Use Case**       | Best for running multiple OS types on one host or when strong isolation is required.          | Best for deploying applications quickly, microservices, and CI/CD pipelines.                      |

## Secrets vs Environment Variables

| Feature        | Environment Variables                                                                                  | Docker Secrets                                                                                                                 |
| -------------- | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| **Definition** | Key-value pairs defined in Dockerfiles, `docker-compose.yml`, or `.env` files to configure containers. | Encrypted values managed by Docker, specifically designed for sensitive information like passwords, API keys, or certificates. |
| **Visibility** | Stored in plain text; accessible by anyone with access to container configuration or image.            | Encrypted and only exposed to containers at runtime; not stored in the image.                                                  |
| **Security**   | Low. Sensitive data can be accidentally exposed in code repositories, logs, or process lists.          | High. Secrets are stored encrypted, transmitted securely, and automatically removed when no longer in use.                     |
| **Scope**      | Available to any container that sets the variable; persists in container environment.                  | Scoped to specific services defined in Docker Swarm or Compose with `secrets` directive.                                       |
| **Use Case**   | Suitable for non-sensitive configuration, such as service URLs or debug flags.                         | Required for sensitive data like database passwords, API tokens, TLS certificates.                                             |

## Docker Network vs Host Network

| Feature          | Docker Network (Bridge)                                                                                         | Host Network                                                                                                  |
| ---------------- | --------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| **Definition**   | Creates a virtual network isolated from the host, where containers communicate through assigned IPs.            | Containers share the host machine’s network stack directly.                                                   |
| **Isolation**    | High. Containers are separated from the host and other networks, improving security.                            | Low. Containers use the host’s IP and ports directly, no network isolation.                                   |
| **Port Mapping** | Required. You must map container ports to host ports using `-p` or `ports` in Compose.                          | Not required. Containers can use host ports directly.                                                         |
| **Performance**  | Slightly lower due to network translation between host and container.                                           | Slightly higher because there is no network translation layer.                                                |
| **Use Case**     | Best for multi-container applications needing isolated communication, service discovery, and secure networking. | Best for applications that need full host network access, like monitoring tools or high-performance services. |
| **Security**     | Safer. Containers cannot access host services unless explicitly allowed.                                        | Less safe. Containers can access all host network services.                                                   |

## Docker Volumes vs Bind Mounts

| Feature         | Docker Volumes                                                                                | Bind Mounts                                                                   |
| --------------- | --------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| **Definition**  | Managed storage by Docker, stored in Docker’s storage area (e.g., `/var/lib/docker/volumes`). | Maps a directory or file from the host filesystem directly into a container.  |
| **Management**  | Docker manages the volume lifecycle, making it portable and easy to backup.                   | User manages the host files; Docker only references them.                     |
| **Portability** | High. Volumes can be easily moved or shared across environments.                              | Low. Paths are tied to the host machine, so portability is limited.           |
| **Security**    | Safer by default. Docker controls access permissions.                                         | Less secure. Container can access any file the host user has access to.       |
| **Use Case**    | Recommended for persistent application data like databases, logs, or uploads.                 | Useful for development, testing, or syncing code directly from the host.      |
| **Performance** | Slightly optimized by Docker, depending on storage driver.                                    | Direct access to host filesystem; performance depends on host and filesystem. |



# Instructions
## configuration_files
- You have to provide /srcs/.env with at least these fields, that should correspond to the mariadb database setup:
```ini
DB_ROOT_PASSWORD=rootpw
DB_PASSWORD=dbpw
DB_USER=username
DB_NAME=db_name
DB_HOST=mariadb:3306 (mandatory)
```
## build
You should be familiar with Makefiles usage.


There is a Makefile in the root of the project, so you just have to **make** for building and running the containers, **make build** for build only.
Once the containers are running, you can run **make run-mariadb**, **make run-wordpress**, or **make run-nginx**, to set up each environment interactively.
To stop the containers, **make down** or **make clean** will do. Or, you can type manually each docker compose commands in the Makefile to do the same thing.
## accessing the website and administration panel
https://toloandr.42.fr (you can use your own by setting up a Domain name and modifying the 'server_name' in nginx.conf)

https://toloandr.42.fr/wp-admin for the admin panel (credentials should be set during wordpress installation process)
## manage the containers
You should be familiar with mariadb, wordpress, and nginx. And additionally, using a linux environement from a terminal.
- Then, you can run: **make run-mariadb**, **make run-wordpress**, or **make run-nginx**.
## manage the volumes
In 'docker-compose.yml', you will find:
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
The **device** section precise where the folder outside the container that will be mounted is, as a volume.

And in the **volumes** section of each service, you can set up one or more volumes like:
```yaml 
volumes:
      - mariadb:/var/lib/mysql
```
'mariadb' is the volume name, and '/var/lib/mysql' is the path inside the contained linked to the mounted volume.

## data persistence
The folder **~/data/wordpress** and **~/data/mariadb** should exist outside the containers. You can modify where the data should be linked by specifying the paths in the **volume->volumeName->device** section as stated above.

You can check the volumes are mounted by typing:
```bash
docker volume ls
```

# Resources
## tutorials
- youtube tutorial about docker (https://www.youtube.com/watch?v=pg19Z8LL06w) to get a basic overview.
- youtube tutorial about mariadb (https://www.youtube.com/watch?v=-b3trv4e5TE) to get a basic overview.
- youtube tutorial about nginx (https://www.youtube.com/watch?v=iInUBOVeBCc) to get a basic overview.
- youtube tutorial about wordpress (https://www.youtube.com/watch?v=R4v_7hh4Yys) to get a basic overview.
## AI usage
- helped setting up each services by providing insightful information about error logs using 
```bash
docker logs mariadb
```
for example.
- Error checking in configuration files writing.



# Quick start

Get the stack running in just a few commands:
> Ensure each executables (commands) are available (make, docker, docker compose)

1. **Build Docker images**:

```bash
make build
```

2. **Start all services**:

```bash
make up
```

3. **Access the website**:

* Open `https://toloandr.42.fr` in your browser.
* For admin panel: `https://toloandr.42.fr/wp-admin` (set credentials during WordPress setup).

4. **Stop all services**:

```bash
make down
```
or 

```bash
make clean
```

---
# BONUS
## redis cache
## ftp
- in the .env file add
```ini
FTP_PASSWORD=your_ft_password
```
## static site
-visit https://toloandr.42.fr/resume/ to see the static file been served.
## adminer
- visit https://toloandr.42.fr/adminer to log into the adminer