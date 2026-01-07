#!/bin/bash

# ===========================================
# Hello Server (Go) - Test Script
# Run this after your container is running
# ===========================================

BASE_URL="http://localhost:8080"
PASS=0
FAIL=0

echo "=========================================="
echo "🧪 Testing Hello Server (Go)"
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
test_endpoint "GET / - Welcome message" "/" "Welcome to Hello Server"

# Test 2: Health check
test_endpoint "GET /health - Health check" "/health" "healthy"

# Test 3: Hello without name (default)
test_endpoint "GET /hello - Hello World (default)" "/hello" "Hello, World!"

# Test 4: Hello with name
test_endpoint "GET /hello?name=Docker - Hello with name" "/hello?name=Docker" "Hello, Docker!"

# Test 5: Time endpoint
test_endpoint "GET /time - Current time" "/time" "current_time"

# Test 6: 404 for unknown path
response=$(curl -s "$BASE_URL/unknown")
if echo "$response" | grep -q "Not found"; then
    echo "✅ PASS: GET /unknown - Returns 404"
    ((PASS++))
else
    echo "❌ FAIL: GET /unknown - Should return Not found"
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
