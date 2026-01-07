# 🧮 Calculator API - Dockerization Challenge

## Application Overview

A simple REST API built with **Java** and **Spring Boot** for basic math operations.

| Property | Value |
|----------|-------|
| Language | Java 17 |
| Framework | Spring Boot 3.2 |
| Build Tool | Maven |
| Port | 8081 |

---

## 🏃 Running Locally (Without Docker)

To understand how the app works before dockerizing:

```bash
# Navigate to the app folder
cd calculator-api

# Build and run with Maven wrapper (if available)
./mvnw spring-boot:run

# OR with Maven installed
mvn spring-boot:run

# OR build JAR and run it
mvn clean package -DskipTests
java -jar target/calculator-api-1.0.0.jar
```

The app will be available at `http://localhost:8081`

---

## 📁 File Structure

```
calculator-api/
├── pom.xml                                           # Maven build file
├── src/
│   └── main/
│       ├── java/
│       │   └── com/dockertest/calculator/
│       │       ├── CalculatorApplication.java        # Main application
│       │       └── CalculatorController.java         # REST endpoints
│       └── resources/
│           └── application.properties                # App configuration
├── INSTRUCTIONS.md                                   # This file
└── Dockerfile                                        # 👈 YOU CREATE THIS
```

---

## 🐳 Your Docker Task

Create a `Dockerfile` in this folder that:

1. Uses an appropriate Java/Maven base image for building
2. Copies the Maven files and source code
3. Builds the application JAR file
4. Creates a runtime image with just Java (no Maven)
5. Exposes port 8081
6. Runs the JAR file

### ⚠️ Important Note for Java

Java applications are **compiled** into JAR files. This means:
- You need Maven to **build** the JAR
- The final container only needs Java runtime (JRE), not Maven
- This is a great use case for **multi-stage builds**

---

## 🔨 Docker Commands You'll Need

### Build the Docker Image

```bash
docker build -t calculator-api .
```

### Run the Container

```bash
docker run -p 8081:8081 calculator-api
```

### Run in Detached Mode (Background)

```bash
docker run -d -p 8081:8081 --name calculator-api-container calculator-api
```

### View Running Containers

```bash
docker ps
```

### View Container Logs

```bash
docker logs calculator-api-container
```

### Stop the Container

```bash
docker stop calculator-api-container
```

### Remove the Container

```bash
docker rm calculator-api-container
```

---

## ✅ Testing Your Dockerized App

Once your container is running, test these endpoints:

### Health Check
```bash
curl http://localhost:8081/health
```

Expected response:
```json
{
  "status": "healthy",
  "service": "calculator-api",
  "timestamp": "2024-01-01T12:00:00Z"
}
```

### Addition
```bash
curl "http://localhost:8081/add?a=5&b=3"
```

Expected response:
```json
{
  "operation": "addition",
  "a": 5.0,
  "b": 3.0,
  "result": 8.0
}
```

### Subtraction
```bash
curl "http://localhost:8081/subtract?a=10&b=4"
```

### Multiplication
```bash
curl "http://localhost:8081/multiply?a=6&b=7"
```

### Division
```bash
curl "http://localhost:8081/divide?a=20&b=4"
```

### Division by Zero (Error Case)
```bash
curl "http://localhost:8081/divide?a=10&b=0"
```

Expected response:
```json
{
  "error": "Cannot divide by zero"
}
```

### Welcome Message
```bash
curl http://localhost:8081/
```

---

**Good luck! 🍀**
