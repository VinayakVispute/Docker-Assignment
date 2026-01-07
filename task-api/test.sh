#!/bin/bash

# ===========================================
# Task API (Node.js) - Test Script
# Run this after your container is running
# ===========================================

BASE_URL="http://localhost:3001"
PASS=0
FAIL=0

echo "=========================================="
echo "🧪 Testing Task API (Node.js + Express)"
echo "   Base URL: $BASE_URL"
echo "=========================================="
echo ""

# Function to test endpoint
test_endpoint() {
    local name="$1"
    local method="$2"
    local endpoint="$3"
    local expected="$4"
    local data="$5"
    
    if [ "$method" == "GET" ]; then
        response=$(curl -s "$BASE_URL$endpoint")
    else
        response=$(curl -s -X "$method" "$BASE_URL$endpoint" -H "Content-Type: application/json" -d "$data")
    fi
    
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
test_endpoint "GET / - Welcome message" "GET" "/" "Welcome to Task API"

# Test 2: Health check
test_endpoint "GET /health - Health check" "GET" "/health" "healthy"

# Test 3: Get all tasks
test_endpoint "GET /tasks - Get all tasks" "GET" "/tasks" "Learn Docker basics"

# Test 4: Get single task
test_endpoint "GET /tasks/1 - Get task by ID" "GET" "/tasks/1" "Learn Docker basics"

# Test 5: Create task
test_endpoint "POST /tasks - Create new task" "POST" "/tasks" "Test Task" '{"title": "Test Task"}'

# Test 6: Get non-existent task (should return 404)
response=$(curl -s "$BASE_URL/tasks/999")
if echo "$response" | grep -q "not found"; then
    echo "✅ PASS: GET /tasks/999 - Returns 404 for missing task"
    ((PASS++))
else
    echo "❌ FAIL: GET /tasks/999 - Should return not found"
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
