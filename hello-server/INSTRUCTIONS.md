# 👋 Hello Server - Dockerization Challenge

## Application Overview

A simple HTTP server built with **Go** using only the standard library.

| Property | Value |
|----------|-------|
| Language | Go 1.21 |
| Framework | Standard library (net/http) |
| Port | 8080 |

---

## 🏃 Running Locally (Without Docker)

To understand how the app works before dockerizing:

```bash
# Navigate to the app folder
cd hello-server

# Run directly with Go
go run main.go

# OR build and run the binary
go build -o hello-server main.go
./hello-server
```

The app will be available at `http://localhost:8080`

---

## 📁 File Structure

```
hello-server/
├── go.mod                # Go module definition
├── main.go               # Main application code
├── INSTRUCTIONS.md       # This file
└── Dockerfile            # 👈 YOU CREATE THIS
```

---

## 🐳 Your Docker Task

Create a `Dockerfile` in this folder that:

1. Uses an appropriate Go base image for building
2. Copies the Go module files and source code
3. Compiles the Go application
4. Creates a minimal final image with just the binary
5. Exposes port 8080
6. Runs the compiled binary

### ⚠️ Important Note for Go

Go is a **compiled language**. This means:
- You need to **compile** the code into a binary
- The final container only needs the binary, not Go itself
- This is a great use case for **multi-stage builds** (optional but recommended)

---

## 🔨 Docker Commands You'll Need

### Build the Docker Image

```bash
docker build -t hello-server .
```

### Run the Container

```bash
docker run -p 8080:8080 hello-server
```

### Run in Detached Mode (Background)

```bash
docker run -d -p 8080:8080 --name hello-server-container hello-server
```

### View Running Containers

```bash
docker ps
```

### View Container Logs

```bash
docker logs hello-server-container
```

### Stop the Container

```bash
docker stop hello-server-container
```

### Remove the Container

```bash
docker rm hello-server-container
```

---

## ✅ Testing Your Dockerized App

Once your container is running, test these endpoints:

### Health Check
```bash
curl http://localhost:8080/health
```

Expected response:
```json
{
  "status": "healthy",
  "service": "hello-server",
  "timestamp": "2024-01-01T12:00:00Z"
}
```

### Hello Greeting (Default)
```bash
curl http://localhost:8080/hello
```

Expected response:
```json
{
  "greeting": "Hello, World!",
  "name": "World",
  "time": "12:00 PM"
}
```

### Hello Greeting (With Name)
```bash
curl "http://localhost:8080/hello?name=Docker"
```

Expected response:
```json
{
  "greeting": "Hello, Docker!",
  "name": "Docker",
  "time": "12:00 PM"
}
```

### Get Current Time
```bash
curl http://localhost:8080/time
```

### Welcome Message
```bash
curl http://localhost:8080/
```

---

**Good luck! 🍀**
