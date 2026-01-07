# 💬 Quote API - Dockerization Challenge

## Application Overview

A simple REST API built with **Python** and **Flask** that serves inspirational quotes.

| Property | Value |
|----------|-------|
| Language | Python 3.12 |
| Framework | Flask 3.x |
| Port | 5000 |

---

## 🏃 Running Locally (Without Docker)

To understand how the app works before dockerizing:

```bash
# Navigate to the app folder
cd quote-api

# Create a virtual environment (recommended)
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the application
python app.py
```

The app will be available at `http://localhost:5000`

---

## 📁 File Structure

```
quote-api/
├── requirements.txt      # Python dependencies
├── app.py                # Main Flask application
├── INSTRUCTIONS.md       # This file
└── Dockerfile            # 👈 YOU CREATE THIS
```

---

## 🐳 Your Docker Task

Create a `Dockerfile` in this folder that:

1. Uses an appropriate Python base image
2. Sets a working directory
3. Copies and installs dependencies from `requirements.txt`
4. Copies the application code
5. Exposes port 5000
6. Runs the Flask application

---

## 🔨 Docker Commands You'll Need

### Build the Docker Image

```bash
docker build -t quote-api .
```

### Run the Container

```bash
docker run -p 5000:5000 quote-api
```

### Run in Detached Mode (Background)

```bash
docker run -d -p 5000:5000 --name quote-api-container quote-api
```

### View Running Containers

```bash
docker ps
```

### View Container Logs

```bash
docker logs quote-api-container
```

### Stop the Container

```bash
docker stop quote-api-container
```

### Remove the Container

```bash
docker rm quote-api-container
```

---

## ✅ Testing Your Dockerized App

Once your container is running, test these endpoints:

### Health Check
```bash
curl http://localhost:5000/health
```

Expected response:
```json
{
  "status": "healthy",
  "service": "quote-api",
  "version": "1.0.0"
}
```

### Get a Random Quote
```bash
curl http://localhost:5000/quote
```

Expected response (example):
```json
{
  "id": 3,
  "text": "Stay hungry, stay foolish.",
  "author": "Steve Jobs"
}
```

### Get All Quotes
```bash
curl http://localhost:5000/quotes
```

### Get Welcome Message
```bash
curl http://localhost:5000/
```
---

**Good luck! 🍀**
