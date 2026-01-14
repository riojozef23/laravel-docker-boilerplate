# 🚀 Laravel + Inertia (Vue) Boilerplate (Dockerized)

Clone this boilerplate and set up your **Laravel development environment** in minutes — fully powered by **Docker**.

This project is designed to work **out of the box with Laravel Blade + PostgreSQL**, while still giving you the option to **upgrade to Inertia + Vue.js** when you need a modern SPA-like experience.

No unnecessary coupling. No forced frontend. Just clean, flexible infrastructure.

---

## ✨ Key Features

* 🚀 **Fast Setup** — Get started quickly using simple `make` commands
* 🐳 **Fully Dockerized** — PHP-FPM, Nginx, Node.js, Composer, and PostgreSQL
* 🧱 **Blade-First by Default** — Use classic Laravel Blade without extra frontend tooling
* ⚡ **Optional Inertia + Vue.js** — Enable only when needed (post-build)
* 🛠️ **Makefile Tooling** — Simple and consistent development workflow
* 📦 **Clean Architecture** — Clear separation between backend, frontend, and infrastructure

---

## ⚙️ Requirements

Make sure the following tools are installed on your system:

1. [Git](https://git-scm.com/) — to clone the repository
2. [Docker](https://www.docker.com/)
3. Docker Compose (included in modern Docker versions)
4. **Make** utility:

   * **Linux / macOS**: Usually pre-installed or available via system package manager
   * **Windows**: Use **Git Bash**, WSL, or a compatible Unix-like shell

---

## 🏎️ Quick Start Guide

### 0️⃣ Environment Configuration

Before building the environment, copy the example environment file and adjust it to your needs:

```bash
cp .env.example .env
```

Edit the `.env` file and make sure the following values match your local setup:

```env
# =========================
# Docker User
# =========================
USER_ID=1000
GROUP_ID=1000

# =========================
# Database (USED BY DOCKER & LARAVEL)
# =========================
DB_CONNECTION=pgsql
DB_HOST=postgres
DB_PORT=5432

POSTGRES_DB=laravelapp
POSTGRES_USER=laravelappuser
POSTGRES_PASSWORD=laravelapp12345
```

> 💡 **Notes:**
>
> * `USER_ID` and `GROUP_ID` should match your local system user to avoid permission issues.
> * Database values are shared between **Docker services** and **Laravel's `.env`** configuration.

---

## 🏎️ Quick Start Guide

### 1️⃣ Clone the Repository

```bash
git clone git@github.com:riojozef23/laravel-docker-boilerplate.git
cd laravel-docker-boilerplate
```

---

### 2️⃣ Build the Environment

Use the Makefile for an automated setup:

```bash
make build
```

This will:

* Build all Docker images
* Start all required containers
* Install a fresh Laravel project if none exists

> 💡 After this step, the application runs using **Laravel Blade + PostgreSQL**.

---

### 3️⃣ Access the Application

Once the containers are running, open your browser:

```
http://localhost:8070
```

> 🔎 If the port is different, check the `docker-compose-dev.yaml` configuration.

---

## 🧱 Application Modes

### ✅ Default Mode — Laravel Blade

By default, this boilerplate runs:

* Laravel (Blade templating)
* PostgreSQL database

No frontend framework is installed or required.

This mode is ideal if you:

* Prefer traditional Laravel Blade
* Want minimal frontend dependencies
* Need a stable backend-first setup

---

### ⚡ Optional Mode — Inertia + Vue.js

If you want to use **Laravel + Inertia + Vue.js**, it must be installed **after the environment is built**.

> ⚠️ Important: Do **not** install Inertia before running `make build`.

#### Enable Inertia + Vue

```bash
make install-breeze
```

This command installs **Laravel Breeze with Inertia + Vue.js** on top of the existing Laravel setup.

This design keeps the base boilerplate flexible and avoids locking you into a specific frontend.

---

## 🔧 Available Make Commands

### 🏗️ Development Lifecycle

| Command             | Description                                                                 |
| ------------------- | --------------------------------------------------------------------------- |
| `make build`        | Build images and start all services                                         |
| `make start`        | Start existing containers                                                   |
| `make stop`         | Stop all running containers                                                 |
| `make down`         | Stop and remove containers, networks, and volumes                           |
| `make healthycheck` | Check health status of all running services                                 |
| `make purge`        | ⚠️ Fully remove containers, images, volumes, and source code (irreversible) |
| `make clean`        | Remove unused Docker resources (system prune)                               |

---

### ⚡ Frontend Setup

| Command               | Description                                  |
| --------------------- | -------------------------------------------- |
| `make install-breeze` | Install Laravel Breeze with Inertia + Vue.js |

---

### 💻 Shell Access

| Command               | Description                                           |
| --------------------- | ----------------------------------------------------- |
| `make laravel-shell`  | Access PHP (Laravel) container                        |
| `make composer-shell` | Access Composer container                             |
| `make node-shell`     | Access Node.js container                              |
| `make postgres-shell` | Access PostgreSQL shell using credentials from `.env` |

---

### 📜 Logs

| Command              | Description          |
| -------------------- | -------------------- |
| `make nginx-logs`    | View Nginx logs      |
| `make laravel-logs`  | View PHP-FPM logs    |
| `make composer-logs` | View Composer logs   |
| `make node-logs`     | View Node.js logs    |
| `make postgres-logs` | View PostgreSQL logs |

---

### 🔐 Permissions Helper

```bash
make fix-permission
```

Fixes common permission issues for:

* `storage`
* `bootstrap/cache`

---

## 🔌 Service Ports

| Service         | Port |
| --------------- | ---- |
| Nginx (Web)     | 8070 |
| Vite Dev Server | 5173 |
| PostgreSQL      | 5432 |

---

## 🗄️ Database Configuration

PostgreSQL is preconfigured using the following environment variables:

* **POSTGRES_DB**: `laravelapp`
* **POSTGRES_USER**: `laravelappuser`
* **POSTGRES_PASSWORD**: `laravelapp12345`
* **Host**: `postgres`
* **Port**: `5432`

These values are defined once in the root `.env` file and shared by:

* Docker PostgreSQL service
* Laravel database configuration

> 💡 Using `POSTGRES_*` variables keeps Docker and Laravel configuration aligned and avoids duplicated or confusing database naming.

---

## 📁 Project Structure

```
.
├── conf/                     # Nginx configuration
├── dockerfiles/              # Dockerfiles (PHP, etc.)
├── sh/                       # Development shell scripts
├── src/                      # Laravel application source
├── docker-compose-dev.yaml   # Docker services definition
├── .env.example              # Example environment configuration
├── Makefile                  # Development automation
└── README.md                 # Project documentation
```

---

## ⚠️ Dangerous Commands Warning

### 🧨 `make purge`

This command performs a **FULL AND IRREVERSIBLE CLEANUP** of the project and related Docker resources.

When you run:

```bash
make purge
```

It will:

* 🗑️ Stop and remove **all project containers**
* 🗑️ Remove **project-related Docker images**
* 🗑️ Remove **unused Docker containers, volumes, images, and networks** (safe prune)
* 🗑️ **DELETE the entire `src/` directory** (Laravel source code)

> ⚠️ **WARNING**
> This action is **destructive and cannot be undone**.
> Use it **only** when you want to completely reset or permanently remove the project.

You will be asked for confirmation before the purge starts.

---

## 🎯 Who Is This For?

This boilerplate was built as a **learning-focused yet production-minded environment**.
It is especially useful for developers who want to understand Laravel in a clean, controlled setup without being forced into frontend decisions too early.

### ✅ Ideal For

* Backend engineers who are **new to Laravel**
* Developers coming from **PHP native, CodeIgniter, Golang, or other backend frameworks**
* Developers who prefer a **Blade-first workflow**
* Anyone who wants a **clean Docker-based Laravel environment**
* Developers who want to **opt-in to Inertia + Vue.js later**, not upfront

### ❌ Not Ideal For

* Absolute beginners looking for step-by-step Laravel tutorials
* Frontend-first SPA-only projects
* Developers who want everything scaffolded automatically without understanding the setup

This project intentionally avoids over-opinionated defaults to stay flexible and educational.

---

## 🧠 Notes

* Blade-only Laravel is fully supported
* Inertia + Vue.js is **opt-in**, not mandatory
* Docker scripts and Makefile are used as-is
* Suitable for solo developers or team onboarding

---

## 🚧 Production Setup (Planned)

This repository currently focuses on a **local development environment** that is optimized for learning, experimentation, and daily development work.

Production-related setup such as:

* Separate production Docker Compose configuration
* Environment hardening and secrets management
* Optimized images and build strategy
* Deployment and runtime considerations

are intentionally **out of scope for now** and planned to be added incrementally in future iterations.

This approach keeps the boilerplate simple, understandable, and suitable as a learning-focused yet production-minded foundation.

---

## 🪪 License

This project is licensed under the [MIT License](LICENSE).

---

👨‍💻 **Developed by:** [@riojozef23](https://github.com/riojozef23)
📧 **Contact:** [riostefanus@gmail.com](mailto:riostefanus@gmail.com)
