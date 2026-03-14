# Notification Service

A microservice built with Ruby on Rails responsible for receiving and storing system notifications from the Web Scraping Manager.

---

## 🏗️ Architecture

This service is part of a microservices system:

```
webscraping-manager  →  notification-service (this)
                     →  auth-service
```

---

## 🛠️ Tech Stack

- **Ruby** 3.2.3
- **Rails** 8.1.2 (API mode)
- **PostgreSQL** 16

---

## 📋 Requirements

- Ruby 3.2.3
- Rails 8.1.2
- PostgreSQL 16
- Docker (optional)

---

## 🚀 Getting Started

### With Docker (recommended)

Clone the main repository and run from the `webscraping-manager` folder:

```bash
git clone https://github.com/your-username/webscraping-manager.git
cd webscraping-manager
cp .env.example .env
docker compose up --build
```

The notification-service will be available at `http://localhost:3002`

### Without Docker

1. Clone the repository:
```bash
git clone https://github.com/your-username/notification-service.git
cd notification-service
```

2. Install dependencies:
```bash
bundle install
```

3. Create the `.env` file:
```bash
cp .env.example .env
```

4. Fill in the environment variables in `.env`

5. Create and migrate the database:
```bash
rails db:create db:migrate
```

6. Start the server:
```bash
rails server -p 3002
```

---

## 📝 Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `DATABASE_URL` | PostgreSQL connection URL | `postgresql://dev:dev@localhost:5432/notification_service_development` |
| `RAILS_ENV` | Rails environment | `development` |

---

## 🔌 API Endpoints

### Create Notification

```
POST /notifications
```

**Request:**
```json
{
  "event_type": "task_completed",
  "task_id": 1,
  "user_id": 1,
  "user_email": "user@email.com",
  "payload": {
    "brand": "BMW",
    "model": "X2 M35i",
    "price": 350000.00
  }
}
```

**Response (201 Created):**
```json
{
  "message": "Notificacao criada com sucesso",
  "notification": {
    "id": 1,
    "event_type": "task_completed",
    "task_id": 1,
    "user_id": 1,
    "user_email": "user@email.com",
    "payload": {
      "brand": "BMW",
      "model": "X2 M35i",
      "price": 350000.00
    },
    "created_at": "2026-03-14T01:20:19.128Z",
    "updated_at": "2026-03-14T01:20:19.128Z"
  }
}
```

---

### List Notifications

```
GET /notifications
```

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "event_type": "task_completed",
    "task_id": 1,
    "user_id": 1,
    "user_email": "user@email.com",
    "payload": {
      "brand": "BMW",
      "model": "X2 M35i",
      "price": 350000.00
    },
    "created_at": "2026-03-14T01:20:19.128Z",
    "updated_at": "2026-03-14T01:20:19.128Z"
  }
]
```

---

## 📣 Event Types

| Event | Description |
|-------|-------------|
| `task_created` | A new scraping task was created |
| `task_completed` | Scraping completed successfully |
| `task_failed` | Scraping failed with an error |

---

## 🗄️ Database

**Table: notifications**

| Column | Type | Description |
|--------|------|-------------|
| id | integer | Primary key |
| event_type | string | Event type (task_created, task_completed, task_failed) |
| task_id | integer | Related task ID |
| user_id | integer | User who owns the task |
| user_email | string | User email |
| payload | jsonb | Additional event data |
| created_at | datetime | Creation timestamp |
| updated_at | datetime | Update timestamp |

---

## 🧪 Running Tests

```bash
bundle exec rspec
```

---

## 🐳 Docker

The service is containerized and managed by the `docker-compose.yml` in the `webscraping-manager` repository.

```bash
# Build and start all services
docker compose up --build

# Start only notification-service
docker compose up notification-service
```