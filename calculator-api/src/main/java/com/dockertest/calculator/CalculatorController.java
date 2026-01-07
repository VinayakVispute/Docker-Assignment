package com.dockertest.calculator;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.HashMap;
import java.util.Map;

@RestController
public class CalculatorController {

    @GetMapping("/")
    public Map<String, Object> home() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Welcome to Calculator API");
        response.put("version", "1.0.0");
        
        Map<String, String> endpoints = new HashMap<>();
        endpoints.put("health", "GET /health");
        endpoints.put("add", "GET /add?a=5&b=3");
        endpoints.put("subtract", "GET /subtract?a=10&b=4");
        endpoints.put("multiply", "GET /multiply?a=6&b=7");
        endpoints.put("divide", "GET /divide?a=20&b=4");
        response.put("endpoints", endpoints);
        
        return response;
    }

    @GetMapping("/health")
    public Map<String, Object> health() {
        Map<String, Object> response = new HashMap<>();
        response.put("status", "healthy");
        response.put("service", "calculator-api");
        response.put("timestamp", Instant.now().toString());
        return response;
    }

    @GetMapping("/add")
    public ResponseEntity<?> add(
            @RequestParam(required = false) Double a,
            @RequestParam(required = false) Double b) {
        
        if (a == null || b == null) {
            return ResponseEntity.badRequest().body(
                Map.of("error", "Both 'a' and 'b' parameters are required")
            );
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("operation", "addition");
        response.put("a", a);
        response.put("b", b);
        response.put("result", a + b);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/subtract")
    public ResponseEntity<?> subtract(
            @RequestParam(required = false) Double a,
            @RequestParam(required = false) Double b) {
        
        if (a == null || b == null) {
            return ResponseEntity.badRequest().body(
                Map.of("error", "Both 'a' and 'b' parameters are required")
            );
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("operation", "subtraction");
        response.put("a", a);
        response.put("b", b);
        response.put("result", a - b);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/multiply")
    public ResponseEntity<?> multiply(
            @RequestParam(required = false) Double a,
            @RequestParam(required = false) Double b) {
        
        if (a == null || b == null) {
            return ResponseEntity.badRequest().body(
                Map.of("error", "Both 'a' and 'b' parameters are required")
            );
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("operation", "multiplication");
        response.put("a", a);
        response.put("b", b);
        response.put("result", a * b);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/divide")
    public ResponseEntity<?> divide(
            @RequestParam(required = false) Double a,
            @RequestParam(required = false) Double b) {
        
        if (a == null || b == null) {
            return ResponseEntity.badRequest().body(
                Map.of("error", "Both 'a' and 'b' parameters are required")
            );
        }
        
        if (b == 0) {
            return ResponseEntity.badRequest().body(
                Map.of("error", "Cannot divide by zero")
            );
        }
        
        Map<String, Object> response = new HashMap<>();
        response.put("operation", "division");
        response.put("a", a);
        response.put("b", b);
        response.put("result", a / b);
        return ResponseEntity.ok(response);
    }
}
