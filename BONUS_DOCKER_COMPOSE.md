# 🐳 Docker Compose - Bonus Challenge

## Overview

Bring all 4 applications together with a single `docker-compose.yml` file!

| Service | Tech Stack | Port |
|---------|------------|------|
| task-api | Node.js + Express | 3001 |
| quote-api | Python + Flask | 5000 |
| hello-server | Go | 8080 |
| calculator-api | Java + Spring Boot | 8081 |

---

## 🎯 Your Task

Create a `docker-compose.yml` file in the root directory (`docker-test/`) that:

1. Defines all 4 services
2. Builds each service from its Dockerfile
3. Maps the correct ports
4. Allows all services to start with a single command

---

## 📁 Expected Structure

```
docker-test/
├── docker-compose.yml        # 👈 YOU CREATE THIS
├── README.md
│
├── task-api/
│   ├── Dockerfile            # (you already created this)
│   └── ...
│
├── quote-api/
│   ├── Dockerfile            # (you already created this)
│   └── ...
│
├── hello-server/
│   ├── Dockerfile            # (you already created this)
│   └── ...
│
└── calculator-api/
    ├── Dockerfile            # (you already created this)
    └── ...
```

---

## 🔨 Docker Compose Commands

### Build All Images
```bash
docker compose build
```

### Start All Services
```bash
docker compose up
```

### Start in Detached Mode (Background)
```bash
docker compose up -d
```

### Build and Start Together
```bash
docker compose up --build
```

### View Running Services
```bash
docker compose ps
```

### View Logs (All Services)
```bash
docker compose logs -f
```

### View Logs (Specific Service)
```bash
docker compose logs -f task-api
```

### Stop All Services
```bash
docker compose down
```

### Stop and Remove Volumes
```bash
docker compose down -v
```

---

## ✅ Testing All Services

After running `docker compose up -d`, verify all services are working:

### Task API (Node.js)
```bash
curl http://localhost:3001/health
curl http://localhost:3001/tasks
```

### Quote API (Python)
```bash
curl http://localhost:5000/health
curl http://localhost:5000/quote
```

### Hello Server (Go)
```bash
curl http://localhost:8080/health
curl "http://localhost:8080/hello?name=Docker"
```

### Calculator API (Java)
```bash
curl http://localhost:8081/health
curl "http://localhost:8081/add?a=10&b=5"
```

### Quick Test Script
```bash
echo "Testing all services..."
echo ""
echo "1. Task API:"
curl -s http://localhost:3001/health | head -c 100
echo ""
echo ""
echo "2. Quote API:"
curl -s http://localhost:5000/health | head -c 100
echo ""
echo ""
echo "3. Hello Server:"
curl -s http://localhost:8080/health | head -c 100
echo ""
echo ""
echo "4. Calculator API:"
curl -s http://localhost:8081/health | head -c 100
echo ""
echo ""
echo "All services tested!"
```

---

## 🎉 Congratulations!

If you've completed this bonus challenge, you've demonstrated:

- ✅ Writing Dockerfiles for 4 different tech stacks
- ✅ Understanding multi-stage builds (Go, Java)
- ✅ Orchestrating multiple containers with Docker Compose
- ✅ Port mapping and service configuration

**You're ready for real-world Docker projects! 🚀**

---

**Good luck! 🍀**
