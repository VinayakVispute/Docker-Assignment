package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net/http"
	"os"
	"time"
)

// Response structures
type WelcomeResponse struct {
	Message   string            `json:"message"`
	Version   string            `json:"version"`
	Endpoints map[string]string `json:"endpoints"`
}

type HealthResponse struct {
	Status    string `json:"status"`
	Service   string `json:"service"`
	Timestamp string `json:"timestamp"`
}

type HelloResponse struct {
	Greeting string `json:"greeting"`
	Name     string `json:"name"`
	Time     string `json:"time"`
}

type ErrorResponse struct {
	Error string `json:"error"`
}

// Helper function to write JSON response
func writeJSON(w http.ResponseWriter, status int, data interface{}) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(data)
}

// Handlers
func homeHandler(w http.ResponseWriter, r *http.Request) {
	if r.URL.Path != "/" {
		writeJSON(w, http.StatusNotFound, ErrorResponse{Error: "Not found"})
		return
	}

	response := WelcomeResponse{
		Message: "Welcome to Hello Server",
		Version: "1.0.0",
		Endpoints: map[string]string{
			"health": "GET /health",
			"hello":  "GET /hello?name=YourName",
			"time":   "GET /time",
		},
	}
	writeJSON(w, http.StatusOK, response)
}

func healthHandler(w http.ResponseWriter, r *http.Request) {
	response := HealthResponse{
		Status:    "healthy",
		Service:   "hello-server",
		Timestamp: time.Now().UTC().Format(time.RFC3339),
	}
	writeJSON(w, http.StatusOK, response)
}

func helloHandler(w http.ResponseWriter, r *http.Request) {
	name := r.URL.Query().Get("name")
	if name == "" {
		name = "World"
	}

	response := HelloResponse{
		Greeting: fmt.Sprintf("Hello, %s!", name),
		Name:     name,
		Time:     time.Now().Format("3:04 PM"),
	}
	writeJSON(w, http.StatusOK, response)
}

func timeHandler(w http.ResponseWriter, r *http.Request) {
	response := map[string]string{
		"current_time": time.Now().UTC().Format(time.RFC3339),
		"timezone":     "UTC",
	}
	writeJSON(w, http.StatusOK, response)
}

func main() {
	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	// Register routes
	http.HandleFunc("/", homeHandler)
	http.HandleFunc("/health", healthHandler)
	http.HandleFunc("/hello", helloHandler)
	http.HandleFunc("/time", timeHandler)

	fmt.Printf("🚀 Hello Server running on http://localhost:%s\n", port)
	fmt.Printf("💚 Health check: http://localhost:%s/health\n", port)

	// Start server
	log.Fatal(http.ListenAndServe(":"+port, nil))
}
