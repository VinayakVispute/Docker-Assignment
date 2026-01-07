#!/bin/bash

# ===========================================
# Quote API (Python + Flask) - Test Script
# Run this after your container is running
# ===========================================

BASE_URL="http://localhost:5000"
PASS=0
FAIL=0

echo "=========================================="
echo "🧪 Testing Quote API (Python + Flask)"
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
test_endpoint "GET / - Welcome message" "/" "Welcome to Quote API"

# Test 2: Health check
test_endpoint "GET /health - Health check" "/health" "healthy"

# Test 3: Get all quotes
test_endpoint "GET /quotes - Get all quotes" "/quotes" "count"

# Test 4: Get random quote
response=$(curl -s "$BASE_URL/quote")
if echo "$response" | grep -q "text"; then
    echo "✅ PASS: GET /quote - Returns a random quote"
    ((PASS++))
else
    echo "❌ FAIL: GET /quote - Should return a quote with 'text' field"
    ((FAIL++))
fi

# Test 5: Get quote by ID
test_endpoint "GET /quotes/1 - Get quote by ID" "/quotes/1" "Steve Jobs"

# Test 6: Get non-existent quote (should return 404)
response=$(curl -s "$BASE_URL/quotes/999")
if echo "$response" | grep -q "not found"; then
    echo "✅ PASS: GET /quotes/999 - Returns 404 for missing quote"
    ((PASS++))
else
    echo "❌ FAIL: GET /quotes/999 - Should return not found"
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
