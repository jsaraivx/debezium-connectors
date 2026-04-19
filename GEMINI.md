# Social Network Data Pipeline Boilerplate

This project provides a local development environment for simulating a social network database and streaming events, orchestrated via Docker Compose.

## 🚀 Project Overview

The environment is designed for rapid prototyping of social network features (users, posts, messages, friendships) and testing data integration patterns.

### Main Technologies
- **Kafka**: Message broker for event streaming.
- **Kafka UI**: management UI for Kafka clusters.
- **PostgreSQL 15**: Relational database for storing user profiles and actions.
- **pgAdmin 4**: Web interface for PostgreSQL administration.
- **Python (psycopg2)**: For data ingestion and CRUD scripting.

## 🛠️ Getting Started

### Prerequisites
- Docker and Docker Compose installed.
- Python 3.x (optional).

### Commands
- **Start the environment**: Run `start.bat`.
- **Stop and cleanup**: Run `destroy.bat`.
- **Initialize Database**: Run the DDL in `START_db.sql`.
- **Import Mock Data**: Use the CSV files (`mock_users.csv`, `mock_actions.csv`) with the `database_operations.ipynb` notebook.

## 📊 Service Access & Credentials

| Service | Address | Credentials |
| :--- | :--- | :--- |
| **Kafka UI** | [http://localhost:8080](http://localhost:8080) | N/A |
| **pgAdmin** | [http://localhost:5050](http://localhost:5050) | `admin@admin.com` / `admin` |
| **PostgreSQL** | `localhost:5432` | User: `streamguard`<br>Pass: `streamguard_2024`<br>DB: `fraud_detection` (Default name from boilerplate) |

## 🗄️ Database Schema
The schema is focused on social interactions:
- **users**: Profile data (username, email, bio).
- **user_actions**: Event log for actions like `Create post`, `Update post`, `Send message`, and `Add new friend`.

## 📁 Project Structure
- `docker-compose.yaml`: Service definitions.
- `START_db.sql`: DDL for the social network schema.
- `mock_users.csv` & `mock_actions.csv`: Mock data for ingestion.
- `database_operations.ipynb`: CRUD and CSV import utility.
- `GEMINI.md`: This instruction manual.
