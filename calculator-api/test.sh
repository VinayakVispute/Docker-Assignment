#!/bin/bash

# ===========================================
# Calculator API (Java + Spring Boot) - Test Script
# Run this after your container is running
# ===========================================

BASE_URL="http://localhost:8081"
PASS=0
FAIL=0

echo "=========================================="
echo "🧪 Testing Calculator API (Java + Spring Boot)"
echo "   Base URL: $BASE_URL"
echo "=========================================="
echo ""

# Function to test endpoint
test_endpoint() {
    local name="$1"
    local endpoint="$2"
    local expected="$3"
    
    response=$(curl -s "$BASE_URL$endpoint")
    
    if echo "$response" | grep -q "$expected"; then
        echo "✅ PASS: $name"
        ((PASS++))
    else
        echo "❌ FAIL: $name"
        echo "   Expected to contain: $expected"
        echo "   Got: $response"
        ((FAIL++))
    fi
}

# Test 1: Welcome endpoint
test_endpoint "GET / - Welcome message" "/" "Welcome to Calculator API"

# Test 2: Health check
test_endpoint "GET /health - Health check" "/health" "healthy"

# Test 3: Addition
test_endpoint "GET /add?a=5&b=3 - Addition (5+3=8)" "/add?a=5&b=3" "8.0"

# Test 4: Subtraction
test_endpoint "GET /subtract?a=10&b=4 - Subtraction (10-4=6)" "/subtract?a=10&b=4" "6.0"

# Test 5: Multiplication
test_endpoint "GET /multiply?a=6&b=7 - Multiplication (6*7=42)" "/multiply?a=6&b=7" "42.0"

# Test 6: Division
test_endpoint "GET /divide?a=20&b=4 - Division (20/4=5)" "/divide?a=20&b=4" "5.0"

# Test 7: Division by zero
response=$(curl -s "$BASE_URL/divide?a=10&b=0")
if echo "$response" | grep -q "Cannot divide by zero"; then
    echo "✅ PASS: GET /divide?a=10&b=0 - Returns divide by zero error"
    ((PASS++))
else
    echo "❌ FAIL: GET /divide?a=10&b=0 - Should return divide by zero error"
    ((FAIL++))
fi

# Test 8: Missing parameters
response=$(curl -s "$BASE_URL/add?a=5")
if echo "$response" | grep -q "required"; then
    echo "✅ PASS: GET /add?a=5 - Returns error for missing parameter"
    ((PASS++))
else
    echo "❌ FAIL: GET /add?a=5 - Should return error for missing 'b' parameter"
    ((FAIL++))
fi

echo ""
echo "=========================================="
echo "📊 Results: $PASS passed, $FAIL failed"
echo "=========================================="

if [ $FAIL -eq 0 ]; then
    echo "🎉 All tests passed!"
    exit 0
else
    echo "⚠️  Some tests failed. Check your Dockerfile."
    exit 1
fi
