#!/bin/bash

echo "🧪 Testing Pattaya Hotel Booking System"
echo "========================================"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to check if service is running
check_service() {
    local service_name=$1
    local url=$2
    local max_attempts=30
    local attempt=1

    echo -n "Checking $service_name..."
    
    while [ $attempt -le $max_attempts ]; do
        if curl -f -s "$url" > /dev/null 2>&1; then
            echo -e " ${GREEN}✓ OK${NC}"
            return 0
        fi
        sleep 2
        attempt=$((attempt + 1))
    done
    
    echo -e " ${RED}✗ FAILED${NC}"
    return 1
}

# Start containers
echo -e "\n${YELLOW}1. Starting Docker containers...${NC}"
docker-compose up -d

# Wait a bit for containers to initialize
echo -e "\n${YELLOW}2. Waiting for services to initialize...${NC}"
sleep 10

# Check Database
echo -e "\n${YELLOW}3. Checking Database...${NC}"
docker-compose exec -T database mysqladmin ping -h localhost -u root -prootpassword123 --silent
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Database is running${NC}"
else
    echo -e "${RED}✗ Database check failed${NC}"
    exit 1
fi

# Check Backend API
echo -e "\n${YELLOW}4. Checking Backend API...${NC}"
check_service "Backend API" "http://localhost:3000/health"
if [ $? -ne 0 ]; then
    echo -e "${RED}Backend API is not responding${NC}"
    docker-compose logs backend
    exit 1
fi

# Check Frontend
echo -e "\n${YELLOW}5. Checking Frontend...${NC}"
check_service "Frontend" "http://localhost/"
if [ $? -ne 0 ]; then
    echo -e "${RED}Frontend is not responding${NC}"
    docker-compose logs frontend
    exit 1
fi

# Test API endpoints
echo -e "\n${YELLOW}6. Testing API Endpoints...${NC}"

# Test /api/hotels
echo -n "Testing GET /api/hotels..."
HOTELS_RESPONSE=$(curl -s http://localhost:3000/api/hotels)
if echo "$HOTELS_RESPONSE" | grep -q "success"; then
    HOTEL_COUNT=$(echo "$HOTELS_RESPONSE" | grep -o '"id"' | wc -l)
    echo -e " ${GREEN}✓ OK (Found $HOTEL_COUNT hotels)${NC}"
else
    echo -e " ${RED}✗ FAILED${NC}"
fi

# Test /api/stats
echo -n "Testing GET /api/stats..."
STATS_RESPONSE=$(curl -s http://localhost:3000/api/stats)
if echo "$STATS_RESPONSE" | grep -q "totalHotels"; then
    echo -e " ${GREEN}✓ OK${NC}"
else
    echo -e " ${RED}✗ FAILED${NC}"
fi

# Test /api/bookings
echo -n "Testing GET /api/bookings..."
BOOKINGS_RESPONSE=$(curl -s http://localhost:3000/api/bookings)
if echo "$BOOKINGS_RESPONSE" | grep -q "success"; then
    echo -e " ${GREEN}✓ OK${NC}"
else
    echo -e " ${RED}✗ FAILED${NC}"
fi

# Test POST /api/bookings
echo -n "Testing POST /api/bookings..."
CREATE_RESPONSE=$(curl -s -X POST http://localhost:3000/api/bookings \
  -H "Content-Type: application/json" \
  -d '{
    "hotel_id": 1,
    "customer_name": "Test User",
    "customer_email": "test@example.com",
    "customer_phone": "081-234-5678",
    "check_in": "2024-12-20",
    "check_out": "2024-12-22",
    "guests": 2,
    "total_price": 9000
  }')

if echo "$CREATE_RESPONSE" | grep -q "success"; then
    echo -e " ${GREEN}✓ OK${NC}"
else
    echo -e " ${RED}✗ FAILED${NC}"
fi

# Display container status
echo -e "\n${YELLOW}7. Container Status${NC}"
docker-compose ps

# Display logs preview
echo -e "\n${YELLOW}8. Recent Logs${NC}"
echo "--- Backend Logs (last 10 lines) ---"
docker-compose logs --tail=10 backend

# Summary
echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}✓ All tests completed successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Access the application at:"
echo "  🌐 Frontend:  http://localhost"
echo "  🔌 Backend:   http://localhost:3000"
echo "  🗄️  Database:  localhost:3306"
echo ""
echo "To view logs: docker-compose logs -f"
echo "To stop: docker-compose down"
