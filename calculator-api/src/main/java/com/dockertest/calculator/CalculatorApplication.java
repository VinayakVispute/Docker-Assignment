package com.dockertest.calculator;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class CalculatorApplication {
    public static void main(String[] args) {
        SpringApplication.run(CalculatorApplication.class, args);
        System.out.println("🧮 Calculator API running on http://localhost:8081");
        System.out.println("💚 Health check: http://localhost:8081/health");
    }
}
