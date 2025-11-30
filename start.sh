#!/bin/bash

echo "🚀 Pattaya Hotel Booking System - Quick Start"
echo "=============================================="

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${YELLOW}Creating .env file from .env.example...${NC}"
    cp .env.example .env
    sed -i 's/your_secure_password_here/rootpassword123/g' .env
    echo -e "${GREEN}✓ .env file created${NC}"
fi

# Build and start services
echo -e "\n${BLUE}Building and starting services...${NC}"
docker-compose up -d --build

# Wait for services
echo -e "\n${YELLOW}Waiting for services to be ready...${NC}"
sleep 15

# Check services
echo -e "\n${BLUE}Checking service status...${NC}"

# Database
for i in {1..20}; do
    if docker-compose exec -T database mysqladmin ping -h localhost -u root -prootpassword123 --silent 2>/dev/null; then
        echo -e "${GREEN}✓ Database is ready${NC}"
        break
    fi
    echo -n "."
    sleep 2
done

# Backend
for i in {1..20}; do
    if curl -f -s http://localhost:3001/health > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Backend API is ready${NC}"
        break
    fi
    echo -n "."
    sleep 2
done

# Frontend
for i in {1..20}; do
    if curl -f -s http://localhost:3000/ > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Frontend is ready${NC}"
        break
    fi
    echo -n "."
    sleep 2
done

# Display info
echo -e "\n${GREEN}=============================================="
echo -e "✓ System is ready!"
echo -e "==============================================${NC}"
echo ""
echo "📱 Access Points:"
echo "  🌐 Frontend:  http://localhost:3000"
echo "  🔌 API:       http://localhost:3001"
echo "  🔍 Health:    http://localhost:3001/health"
echo "  🗄️  Database:  localhost:3306"
echo ""
echo "📊 Quick Test:"
echo "  curl http://localhost:3001/api/hotels"
echo "  curl http://localhost:3001/api/stats"
echo ""
echo "🛠️  Management:"
echo "  View logs:    docker-compose logs -f"
echo "  Stop:         docker-compose down"
echo "  Restart:      docker-compose restart"
echo ""