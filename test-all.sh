#!/bin/bash

# ===========================================
# Master Test Script - Tests ALL Services
# Run this after docker compose up
# ===========================================

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║       🐳 Docker Assessment - Master Test Suite           ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

TOTAL_PASS=0
TOTAL_FAIL=0

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check if service is running
check_service() {
    local name="$1"
    local url="$2"
    
    if curl -s --connect-timeout 2 "$url/health" > /dev/null 2>&1; then
        echo -e "${GREEN}✓${NC} $name is running"
        return 0
    else
        echo -e "${RED}✗${NC} $name is NOT running at $url"
        return 1
    fi
}

# Function to test endpoint
test_endpoint() {
    local endpoint="$1"
    local expected="$2"
    local description="$3"
    
    response=$(curl -s --connect-timeout 5 "$endpoint")
    
    if echo "$response" | grep -q "$expected"; then
        echo -e "  ${GREEN}✅${NC} $description"
        ((TOTAL_PASS++))
        return 0
    else
        echo -e "  ${RED}❌${NC} $description"
        echo "      Expected: $expected"
        ((TOTAL_FAIL++))
        return 1
    fi
}

echo "📡 Checking service availability..."
echo ""

# Check all services first
check_service "Task API (Node.js:3001)" "http://localhost:3001"
TASK_RUNNING=$?

check_service "Quote API (Python:5000)" "http://localhost:5000"
QUOTE_RUNNING=$?

check_service "Hello Server (Go:8080)" "http://localhost:8080"
HELLO_RUNNING=$?

check_service "Calculator API (Java:8081)" "http://localhost:8081"
CALC_RUNNING=$?

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Test Task API
if [ $TASK_RUNNING -eq 0 ]; then
    echo ""
    echo -e "${BLUE}🧪 Testing Task API (Node.js + Express)${NC}"
    test_endpoint "http://localhost:3001/" "Welcome to Task API" "GET / - Welcome"
    test_endpoint "http://localhost:3001/health" "healthy" "GET /health - Health check"
    test_endpoint "http://localhost:3001/tasks" "Learn Docker" "GET /tasks - List tasks"
fi

# Test Quote API
if [ $QUOTE_RUNNING -eq 0 ]; then
    echo ""
    echo -e "${BLUE}🧪 Testing Quote API (Python + Flask)${NC}"
    test_endpoint "http://localhost:5000/" "Welcome to Quote API" "GET / - Welcome"
    test_endpoint "http://localhost:5000/health" "healthy" "GET /health - Health check"
    test_endpoint "http://localhost:5000/quote" "text" "GET /quote - Random quote"
fi

# Test Hello Server
if [ $HELLO_RUNNING -eq 0 ]; then
    echo ""
    echo -e "${BLUE}🧪 Testing Hello Server (Go)${NC}"
    test_endpoint "http://localhost:8080/" "Welcome to Hello Server" "GET / - Welcome"
    test_endpoint "http://localhost:8080/health" "healthy" "GET /health - Health check"
    test_endpoint "http://localhost:8080/hello?name=Docker" "Hello, Docker" "GET /hello - Greeting"
fi

# Test Calculator API
if [ $CALC_RUNNING -eq 0 ]; then
    echo ""
    echo -e "${BLUE}🧪 Testing Calculator API (Java + Spring Boot)${NC}"
    test_endpoint "http://localhost:8081/" "Welcome to Calculator API" "GET / - Welcome"
    test_endpoint "http://localhost:8081/health" "healthy" "GET /health - Health check"
    test_endpoint "http://localhost:8081/add?a=5&b=3" "8.0" "GET /add - Addition"
    test_endpoint "http://localhost:8081/multiply?a=6&b=7" "42.0" "GET /multiply - Multiplication"
fi

# Summary
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                    📊 TEST SUMMARY                       ║"
echo "╠══════════════════════════════════════════════════════════╣"
printf "║  %-20s %s                              ║\n" "Passed:" "$TOTAL_PASS"
printf "║  %-20s %s                              ║\n" "Failed:" "$TOTAL_FAIL"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

if [ $TOTAL_FAIL -eq 0 ] && [ $TOTAL_PASS -gt 0 ]; then
    echo "🎉 All tests passed! Great job!"
    exit 0
else
    echo "⚠️  Some tests failed or services are not running."
    echo "   Make sure all containers are running with: docker compose ps"
    exit 1
fi
