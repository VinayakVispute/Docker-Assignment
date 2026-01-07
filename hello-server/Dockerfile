# Hello Server - Go (Multi-stage build)
# Stage 1: Build
FROM golang:1.21-alpine AS builder

WORKDIR /app

# Copy Go module files
COPY go.mod .

# Copy source code
COPY main.go .

# Build static binary (required for scratch image)
# CGO_ENABLED=0 = no C dependencies
RUN CGO_ENABLED=0 go build -o hello-server main.go

# Stage 2: Runtime (scratch = empty image, ~0 bytes!)
FROM scratch

# Copy only the binary from builder
COPY --from=builder /app/hello-server /hello-server

# Document the exposed port
EXPOSE 8080

# Start the server
ENTRYPOINT ["/hello-server"]
