# Kafka & Postgres Boilerplate

This project configures a local environment with Kafka (KRaft), Kafka UI, PostgreSQL, and pgAdmin using Docker Compose.

## 🚀 How to Start

Run the `start.bat` file.

## 🛠️ Services and Access

| Service | Local Access | Credentials |
| :--- | :--- | :--- |
| **Kafka UI** | [http://localhost:8080](http://localhost:8080) | - |
| **pgAdmin** | [http://localhost:5050](http://localhost:5050) | `admin@admin.com` / `admin` |
| **Postgres** | `localhost:5432` | `streamguard` / `streamguard_2024` |
| **Kafka Broker** | `localhost:29092` | (External) |

## 📁 Persistence
Kafka and Postgres data are persisted in local Docker volumes defined in `docker-compose.yaml`.

## 🧹 Cleanup
To stop and **remove all data**, run the `destroy.bat` file.
