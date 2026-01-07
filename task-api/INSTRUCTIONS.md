# 📋 Task API - Dockerization Challenge

## Application Overview

A simple REST API built with **Node.js** and **Express.js** for managing tasks.

| Property | Value |
|----------|-------|
| Language | Node.js 20 |
| Framework | Express.js 4.x |
| Port | 3001 |

---

## 🏃 Running Locally (Without Docker)

To understand how the app works before dockerizing:

```bash
# Navigate to the app folder
cd task-api

# Install dependencies
npm install

# Start the application
npm start
```

The app will be available at `http://localhost:3001`

---

## 📁 File Structure

```
task-api/
├── package.json          # Dependencies and scripts
├── src/
│   └── index.js          # Main application code
├── INSTRUCTIONS.md       # This file
└── Dockerfile            # 👈 YOU CREATE THIS
```

---

## 🐳 Your Docker Task

Create a `Dockerfile` in this folder that:

1. Uses an appropriate Node.js base image
2. Copies the application files
3. Installs dependencies
4. Exposes port 3001
5. Starts the application

---

## 🔨 Docker Commands You'll Need

### Build the Docker Image

```bash
docker build -t task-api .
```

### Run the Container

```bash
docker run -p 3001:3001 task-api
```

### Run in Detached Mode (Background)

```bash
docker run -d -p 3001:3001 --name task-api-container task-api
```

### View Running Containers

```bash
docker ps
```

### View Container Logs

```bash
docker logs task-api-container
```

### Stop the Container

```bash
docker stop task-api-container
```

### Remove the Container

```bash
docker rm task-api-container
```

---

## ✅ Testing Your Dockerized App

Once your container is running, test these endpoints:

### Health Check
```bash
curl http://localhost:3001/health
```

Expected response:
```json
{
  "status": "healthy",
  "timestamp": "2024-01-01T12:00:00.000Z",
  "uptime": 5.123
}
```

### Get All Tasks
```bash
curl http://localhost:3001/tasks
```

### Create a New Task
```bash
curl -X POST http://localhost:3001/tasks \
  -H "Content-Type: application/json" \
  -d '{"title": "My new task"}'
```

### Get Welcome Message
```bash
curl http://localhost:3001/
```
---
**Good luck! 🍀**
