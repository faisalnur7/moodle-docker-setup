# 🎓 Moodle Local Development Setup (Docker + Apache + MySQL + Redis)

A complete Docker Compose setup for running Moodle locally with PHP 8.2 and Apache, MySQL 8.4 (Moodle 5.x compatible), Redis caching, and phpMyAdmin. Includes health checks, persistent volumes, cron execution, and optimized PHP/Apache configuration for efficient local development.

This repository provides a **fully containerized local development environment for Moodle** using **Docker Compose**.
It is optimized for **Moodle 5.x**, **MySQL 8.4**, **PHP 8.2**, **Redis caching**, and includes **phpMyAdmin** for database management.

---

## 🚀 Features

* ✅ Moodle running on **PHP 8.2 + Apache**
* ✅ **MySQL 8.4** (compatible with Moodle 5.x)
* ✅ **Redis 7** for application caching
* ✅ **phpMyAdmin** for database administration
* ✅ Moodle **cron** enabled inside container
* ✅ Health-check based service dependency
* ✅ Persistent volumes for database & moodledata
* ✅ Secure Apache & PHP configuration
* ✅ Ready for local development on Linux / macOS / Windows

---

## 📁 Project Structure

```text
your-project/
├── docker-compose.yml
├── Dockerfile
├── docker-entrypoint.sh
├── apache-config.conf
├── moodle/
│   ├── admin/
│   ├── auth/
│   ├── blocks/
│   ├── config-dist.php
│   └── (all Moodle core files)
└── README.md
```

---

## 🧰 Requirements

Make sure you have the following installed:

* **Docker** ≥ 24.x
* **Docker Compose** ≥ v2
* Minimum **4GB RAM** recommended
* Free ports: `8080`, `8081`

---

## ⚙️ Services Overview

| Service    | Container Name    | Port | Description            |
| ---------- | ----------------- | ---- | ---------------------- |
| Moodle     | `moodle_app`      | 8080 | Moodle web application |
| MySQL      | `moodle_database` | —    | Moodle database        |
| phpMyAdmin | `moodle_myadmin`  | 8081 | DB management UI       |
| Redis      | `moodle_rdis`     | —    | Cache backend          |

---

## 🔐 Default Credentials

### MySQL

```text
Host: db
Port: 3306
Database: moodle
Username: moodle
Password: moodlepass
```

### MySQL Root

```text
Username: root
Password: password
```

---

## ▶️ Getting Started

### 1️⃣ Clone Repository

```bash
git clone https://github.com/your-username/moodle-docker.git
cd moodle-docker
```

---

### 2️⃣ Add Moodle Core Files

Download Moodle from the official site:

👉 [https://download.moodle.org](https://download.moodle.org)

Extract all files into the `moodle/` directory:

```text
moodle/
├── admin
├── course
├── lib
├── mod
└── index.php
```

> ⚠️ **Do not rename the folder** — it must be `moodle`

---

### 3️⃣ Build & Start Containers

```bash
docker compose up -d --build
```

⏳ First startup may take a few minutes.

---

## 🌐 Access URLs

| Service    | URL                                            |
| ---------- | ---------------------------------------------- |
| Moodle     | [http://localhost:8080](http://localhost:8080) |
| phpMyAdmin | [http://localhost:8081](http://localhost:8081) |

---

## 🧪 Moodle Installation (First Run)

1. Open:
   👉 [http://localhost:8080](http://localhost:8080)

2. Choose language

3. Database settings:

   ```text
   Type: MySQLi
   Host: db
   Database: moodle
   User: moodle
   Password: moodlepass
   Port: 3306
   ```

4. Moodle will auto-detect:

   ```text
   Data directory: /var/moodledata
   ```

5. Complete installation 🎉

---

## ⏱ Moodle Cron

Moodle cron runs **every minute** inside the container:

```cron
* * * * * www-data php /var/www/html/admin/cli/cron.php
```

To check logs:

```bash
docker logs moodle_app
```

---

## 🧠 Redis Configuration (Recommended)

After installation, enable Redis cache in Moodle:

**Site administration → Plugins → Caching → Configuration**

Example Redis config:

```text
Server: redis
Port: 6379
```

---

## 📦 Volumes & Persistence

| Volume       | Purpose             |
| ------------ | ------------------- |
| `db_data`    | MySQL database      |
| `moodledata` | Moodle file storage |

Data persists even after container restart.

---

## 🔧 Useful Commands

### Stop containers

```bash
docker compose down
```

### Restart everything

```bash
docker compose restart
```

### View logs

```bash
docker logs -f moodle_app
```

### Enter Moodle container

```bash
docker exec -it moodle_app bash
```

---

## 🛡 Security Notes (Local Only)

* Default credentials are **NOT safe for production**
* Apache SSL is not enabled (local use only)
* Permissions are relaxed for development

---

## 🚫 Production Warning

> ❗ This setup is **for local development only**
> For production, you must:

* Use HTTPS
* Harden file permissions
* Secure environment variables
* Use managed DB & Redis
* Enable backups

---

## 🤝 Contributing

Pull requests are welcome.
Please ensure changes do not break Moodle compatibility.

---

## 📜 License

This repository is provided for educational and development purposes.
Moodle™ is a registered trademark of **Moodle Pty Ltd**.

---

## 🙌 Credits

* Moodle.org
* Docker
* PHP
* MySQL
* Redis