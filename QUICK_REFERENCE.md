# ⚡ Quick Reference - คำสั่งด่วน

## 🚀 Start & Stop

```bash
# Quick Start (ใช้คำสั่งเดียว)
./start.sh

# Manual Start
docker-compose up -d --build

# Stop
docker-compose down

# Stop + ลบ volumes
docker-compose down -v

# Restart
docker-compose restart

# Restart specific service
docker-compose restart backend
```

## 📊 ตรวจสอบสถานะ

```bash
# ดู containers ที่รันอยู่
docker-compose ps

# ดู logs ทั้งหมด
docker-compose logs -f

# ดู logs service เฉพาะ
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f database

# ดู resource usage
docker stats
```

## 🔍 Health Checks

```bash
# ตรวจสอบ Database
docker-compose exec database mysqladmin ping -h localhost -u root -p

# ตรวจสอบ Backend
curl http://localhost:3000/health

# ตรวจสอบ Frontend
curl http://localhost/
```

## 🗄️ Database Commands

```bash
# เข้าสู่ MySQL
docker-compose exec database mysql -u root -p hotel_booking

# Import SQL file
docker-compose exec -T database mysql -u root -p hotel_booking < backup.sql

# Export database
docker-compose exec database mysqldump -u root -p hotel_booking > backup.sql

# SQL Commands ใน MySQL shell:
SHOW TABLES;
SELECT * FROM hotels;
SELECT * FROM bookings ORDER BY created_at DESC LIMIT 5;
SELECT COUNT(*) FROM bookings;
```

## 🔌 API Testing

```bash
# Get all hotels
curl http://localhost:3000/api/hotels | jq

# Get specific hotel
curl http://localhost:3000/api/hotels/1 | jq

# Get all bookings
curl http://localhost:3000/api/bookings | jq

# Get statistics
curl http://localhost:3000/api/stats | jq

# Create booking
curl -X POST http://localhost:3000/api/bookings \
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
  }'
```

## 🐛 Debugging

```bash
# เข้าไปใน container
docker-compose exec backend sh
docker-compose exec frontend sh
docker-compose exec database bash

# ดู environment variables
docker-compose exec backend env

# ตรวจสอบ network
docker network ls
docker network inspect pattaya-hotel-booking_hotel_network

# ตรวจสอบ volumes
docker volume ls
docker volume inspect pattaya-hotel-booking_db_data
```

## 🧹 Cleanup

```bash
# ลบ containers และ networks
docker-compose down

# ลบ volumes ด้วย
docker-compose down -v

# ลบ images
docker-compose down --rmi all

# ลบทุกอย่างรวม orphans
docker-compose down -v --remove-orphans

# Clean Docker system
docker system prune -a
```

## 🔄 Rebuild

```bash
# Rebuild ทั้งหมด
docker-compose build --no-cache

# Rebuild service เฉพาะ
docker-compose build --no-cache backend

# Rebuild และ restart
docker-compose up -d --build
```

## 📝 Git Commands

```bash
# ตรวจสอบสถานะ
git status

# Add ทุกไฟล์
git add .

# Commit
git commit -m "Your message"

# Push
git push origin main

# Pull latest
git pull origin main

# ดู commit history
git log --oneline -10
```

## 🎯 Jenkins

```bash
# ดู Jenkins logs
docker logs -f jenkins

# Restart Jenkins
docker restart jenkins

# Trigger build ผ่าน Git push
git add .
git commit -m "Trigger Jenkins build"
git push origin main
```

## 🌐 Access Points

```
Frontend:        http://localhost
Backend API:     http://localhost:3000
Health Check:    http://localhost:3000/health
Database:        localhost:3306
Jenkins:         http://localhost:8080
```

## 🔐 Default Credentials

```
Database:
  User:     root
  Password: rootpassword123
  Database: hotel_booking

Jenkins:
  Admin password: (ดูจาก initial setup)
```

## 📦 Ports

```
80     - Frontend (Nginx)
3000   - Backend API (Node.js)
3306   - Database (MySQL)
8080   - Jenkins UI
50000  - Jenkins agent
```

## 🚨 Common Issues

### Port already in use
```bash
# หา process ที่ใช้ port
lsof -i :3000
lsof -i :80

# Kill process
kill -9 <PID>
```

### Database connection error
```bash
# Restart database
docker-compose restart database

# ตรวจสอบ logs
docker-compose logs database
```

### Build failed
```bash
# Clean build
docker-compose down -v
docker system prune -a
docker-compose up -d --build
```

## 📊 Monitoring

```bash
# Real-time resource monitoring
docker stats

# Disk usage
docker system df

# Container details
docker-compose top
```

## 🔧 Development

```bash
# Watch logs
docker-compose logs -f backend | grep -i error

# Copy files from container
docker cp backend:/app/server.js ./server.js.backup

# Copy files to container
docker cp ./new-file.js backend:/app/

# Execute command in running container
docker-compose exec backend npm list
```

---

**💡 Tips:**
- ใช้ `./start.sh` สำหรับ quick start
- ใช้ `./test.sh` สำหรับ testing
- ดู logs เสมอเมื่อมีปัญหา: `docker-compose logs -f`
- Rebuild เมื่อเปลี่ยนโค้ด: `docker-compose up -d --build`
