# 🐳 Docker Fundamentals Assessment

## Containerize Multi-Stack Applications

---

## 📋 Overview

**Objective:** Dockerize 4 simple applications written in different programming languages.

**Difficulty Level:** Beginner to Intermediate

**Estimated Time:** 2-3 hours

**What You Will Do:**
- Write a `Dockerfile` for each of the 4 applications
- Build and run each container successfully
- Verify that each application works correctly inside its container
- (Bonus) Create a `docker-compose.yml` to run all services together

---

## 🗂️ Project Structure

```
docker-test/
│
├── README.md                   # This file
├── docker-compose.yml          # BONUS: You will create this
│
├── task-api/                   # Application 1: Node.js + Express
│   ├── package.json
│   ├── src/
│   │   └── index.js
│   └── Dockerfile              # ✏️ YOU CREATE THIS
│
├── quote-api/                  # Application 2: Python + Flask
│   ├── requirements.txt
│   ├── app.py
│   └── Dockerfile              # ✏️ YOU CREATE THIS
│
├── hello-server/               # Application 3: Go
│   ├── go.mod
│   ├── main.go
│   └── Dockerfile              # ✏️ YOU CREATE THIS
│
└── calculator-api/             # Application 4: Java + Spring Boot
    ├── pom.xml
    ├── src/
    │   └── main/java/...
    └── Dockerfile              # ✏️ YOU CREATE THIS
```

---

## 🚀 Applications

### 1️⃣ Task API (Node.js + Express)

| Property | Value |
|----------|-------|
| **Language** | Node.js 20 |
| **Framework** | Express.js |
| **Port** | 3001 |
| **Purpose** | Simple REST API for managing tasks |

**Endpoints:**
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Welcome message |
| GET | `/health` | Health check |
| GET | `/tasks` | Get all tasks |
| POST | `/tasks` | Create a new task |

**Your Task:**
- Create a Dockerfile that runs this Node.js application
- The app should be accessible at `http://localhost:3001`

---

### 2️⃣ Quote API (Python + Flask)

| Property | Value |
|----------|-------|
| **Language** | Python 3.12 |
| **Framework** | Flask |
| **Port** | 5000 |
| **Purpose** | Returns random inspirational quotes |

**Endpoints:**
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Welcome message |
| GET | `/health` | Health check |
| GET | `/quote` | Get a random quote |
| GET | `/quotes` | Get all quotes |

**Your Task:**
- Create a Dockerfile that runs this Python Flask application
- The app should be accessible at `http://localhost:5000`

---

### 3️⃣ Hello Server (Go)

| Property | Value |
|----------|-------|
| **Language** | Go 1.21 |
| **Framework** | Standard library (net/http) |
| **Port** | 8080 |
| **Purpose** | Simple HTTP server with greeting messages |

**Endpoints:**
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Welcome message |
| GET | `/health` | Health check |
| GET | `/hello?name=YourName` | Personalized greeting |

**Your Task:**
- Create a Dockerfile that compiles and runs this Go application
- The app should be accessible at `http://localhost:8080`

---

### 4️⃣ Calculator API (Java + Spring Boot)

| Property | Value |
|----------|-------|
| **Language** | Java 17 |
| **Framework** | Spring Boot 3.x |
| **Port** | 8081 |
| **Purpose** | Simple calculator with basic math operations |

**Endpoints:**
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/` | Welcome message |
| GET | `/health` | Health check |
| GET | `/add?a=5&b=3` | Add two numbers |
| GET | `/subtract?a=10&b=4` | Subtract two numbers |
| GET | `/multiply?a=6&b=7` | Multiply two numbers |
| GET | `/divide?a=20&b=4` | Divide two numbers |

**Your Task:**
- Create a Dockerfile that builds and runs this Java Spring Boot application
- The app should be accessible at `http://localhost:8081`

---

## 📜 Rules & Constraints

### ✅ What You Must Do

1. Create a `Dockerfile` in each application folder
2. Each container must expose the correct port
3. Each application must respond correctly to its endpoints
4. Use official base images from Docker Hub

### ⚠️ Constraints

| Rule | Requirement |
|------|-------------|
| **Base Images** | Use official images only (node, python, golang, eclipse-temurin, etc.) |
| **Version Tags** | Always use specific version tags (e.g., `node:20-alpine`, NOT `node:latest`) |
| **Port Mapping** | Map container ports to the specified host ports |
| **No Code Changes** | Do NOT modify the application source code |

### ❌ What You Should NOT Do

- Do not modify any source code files (`.js`, `.py`, `.go`, `.java`)
- Do not change `package.json`, `requirements.txt`, `go.mod`, or `pom.xml`
- Do not use pre-built images of these applications
- Do not copy Dockerfiles from external sources

---

After running, all services should be accessible:
- Task API: http://localhost:3001
- Quote API: http://localhost:5000
- Hello Server: http://localhost:8080
- Calculator API: http://localhost:8081

---

## ✅ Evaluation Criteria

| Criteria | Points | Description |
|----------|--------|-------------|
| **Dockerfile Correctness** | 40 | Each Dockerfile builds without errors (10 pts each) |
| **Container Runs** | 30 | Each container starts and runs successfully (7.5 pts each) |
| **Endpoints Work** | 20 | All endpoints respond correctly (5 pts each) |
| **Best Practices** | 10 | Version pinning, appropriate base images, clean structure |
| **Bonus: Docker Compose** | +15 | Working docker-compose.yml for all services |

**Total: 100 points (+15 bonus)**

### Grading Scale

| Score | Grade |
|-------|-------|
| 90-100+ | Excellent ⭐ |
| 75-89 | Good 👍 |
| 60-74 | Satisfactory ✓ |
| Below 60 | Needs Practice 📚 |

---

## 📤 Submission Guidelines

Your submission should include:

```
your-submission/
├── task-api/
│   └── Dockerfile
├── quote-api/
│   └── Dockerfile
├── hello-server/
│   └── Dockerfile
├── calculator-api/
│   └── Dockerfile
└── docker-compose.yml      # (if attempting bonus)
```

**Before submitting, verify:**

- [ ] All 4 images build successfully with `docker build`
- [ ] All 4 containers run without crashing
- [ ] All health check endpoints return a response
- [ ] All application endpoints work correctly

---

## 🔗 Helpful Resources

- [Docker Documentation](https://docs.docker.com/)
- [Dockerfile Reference](https://docs.docker.com/engine/reference/builder/)
- [Docker Hub - Official Images](https://hub.docker.com/search?q=&type=image&image_filter=official)

---

**Good luck! 🍀**

*Remember: The goal is to learn Docker by doing. Take your time, experiment, and don't be afraid to make mistakes!*
