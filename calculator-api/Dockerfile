FROM maven:3.9.12-eclipse-temurin-21 AS builder


WORKDIR /app

# Copy pom.xml FIRST for dependency caching
COPY pom.xml .

# Copy source code
COPY src ./src

# Build the application
RUN mvn clean package -DskipTests

# Stage 2: Runtime (JRE only - much smaller!)
FROM maven:3.9.12-eclipse-temurin-21

WORKDIR /app

# Copy only the JAR from builder
COPY --from=builder /app/target/calculator-api-1.0.0.jar app.jar

# Document the exposed port
EXPOSE 8081

# Start the application
CMD ["java", "-jar", "app.jar"]

