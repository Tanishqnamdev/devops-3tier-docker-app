# 🚀 Docker 3-Tier Application

## 📌 Setup Instructions
Run:
docker compose up --build

---

## 🏗 Architecture

[ Browser ]
     ↓
[ Nginx (Frontend) ]
     ↓ /api
[ Backend API ]
     ↓
[ MySQL DB ]

---

## ⚙️ Explanation

### Backend ↔ MySQL
- Backend uses wait-for-db.sh
- Ensures MySQL is ready before starting

### Dynamic Frontend Config
- nginx.conf.template used
- BACKEND_URL injected via env variable

### Communication
- Docker network (service names)
- frontend → backend → mysql

---

## 🧪 Testing

Frontend:
http://localhost

Backend via proxy:
http://localhost/api/

Health check:
http://localhost/api/health

---

## 💥 Failure Scenario

Command:
docker restart <mysql-container>

### Behavior:
- Backend temporarily loses DB connection
- Health API returns unhealthy
- Once MySQL is back (~5–10 sec), backend reconnects automatically

---

## 📊 Logging
docker compose logs -f

---

## ⭐ Bonus Implemented
✔ Multi-stage ready base (lightweight alpine)  
✔ Non-root user in backend  
✔ Health checks implemented  
✔ Clean minimal Docker images  