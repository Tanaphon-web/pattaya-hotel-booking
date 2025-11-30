# 🏖️ ระบบจองโรงแรมและพูลวิลล่าพัทยา

โปรเจกต์ระบบจองโรงแรมและพูลวิลล่าออนไลน์ พร้อม CI/CD Pipeline ด้วย Jenkins และ Docker

## 📋 รายละเอียดโปรเจกต์

ระบบจองที่พักออนไลน์ที่มีโรงแรมและพูลวิลล่าในพัทยา 5 แห่ง ได้แก่:

### โรงแรม (Hotels)
1. **Hilton Pattaya** - โรงแรมหรู 5 ดาวติดทะเล
2. **Centara Grand Mirage Beach Resort** - รีสอร์ทครอบครัวมีสวนน้ำ
3. **Royal Cliff Hotels Group** - กลุ่มโรงแรมบนเนินเขาวิวทะเล

### พูลวิลล่า (Pool Villas)
4. **Luxury Ocean View Pool Villa** - พูลวิลล่า 4 ห้องนอน รองรับสูงสุด 8 คน
5. **Modern Tropical Pool Villa** - วิลล่าสไตล์ทรอปิคอล 3 ห้องนอน รองรับสูงสุด 6 คน

## 🏗️ สถาปัตยกรรมระบบ

```
├── backend/              # Node.js + Express API
│   ├── server.js        # Main application
│   ├── package.json     # Dependencies
│   ├── Dockerfile       # Backend container
│   └── .env            # Environment variables
├── frontend/            # Static HTML/CSS/JS
│   ├── index.html      # Main UI
│   ├── nginx.conf      # Nginx configuration
│   └── Dockerfile      # Frontend container
├── database/           
│   └── init.sql        # Database schema & seed data
├── docker-compose.yml  # Multi-container orchestration
├── Jenkinsfile        # CI/CD pipeline
├── .env.example       # Environment template
└── README.md          # Documentation
```

## 🛠️ เทคโนโลยีที่ใช้

- **Backend**: Node.js, Express.js
- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Database**: MySQL 8.0
- **Containerization**: Docker, Docker Compose
- **CI/CD**: Jenkins
- **Web Server**: Nginx

## 📦 ความต้องการของระบบ

- Docker Engine 20.10+
- Docker Compose 1.29+
- Jenkins 2.300+ (สำหรับ CI/CD)
- Git
- Node.js 18+ (สำหรับ development)
- VS Code (แนะนำ) - ดู [VSCODE_SETUP.md](VSCODE_SETUP.md)

## 🚀 การติดตั้งและใช้งาน

### ตั้งค่า VS Code (แนะนำ)

```bash
# ติดตั้ง VS Code extensions อัตโนมัติ
./install-vscode-extensions.sh    # Linux/Mac
install-vscode-extensions.bat      # Windows

# หรืออ่านคู่มือเต็ม
# ดู VSCODE_SETUP.md
```

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/pattaya-hotel-booking.git
cd pattaya-hotel-booking
```

### 2. ตั้งค่า Environment Variables

```bash
cp .env.example .env
```

แก้ไขไฟล์ `.env` ตามต้องการ:
```env
DB_HOST=database
DB_USER=root
DB_PASSWORD=your_secure_password
DB_NAME=hotel_booking
PORT=3000
```

### 3. รันด้วย Docker Compose

```bash
# Build และ start services
docker-compose up -d --build

# ตรวจสอบสถานะ
docker-compose ps

# ดู logs
docker-compose logs -f
```

### 4. เข้าใช้งานระบบ

- **Frontend**: http://localhost
- **Backend API**: http://localhost:3000
- **Database**: localhost:3306

## 🔌 API Endpoints

### Hotels

```bash
# GET all hotels
GET /api/hotels

# GET hotel by ID
GET /api/hotels/:id
```

### Bookings

```bash
# GET all bookings
GET /api/bookings

# GET booking by ID
GET /api/bookings/:id

# POST create booking
POST /api/bookings
{
  "hotel_id": 1,
  "customer_name": "John Doe",
  "customer_email": "john@email.com",
  "customer_phone": "081-234-5678",
  "check_in": "2024-12-15",
  "check_out": "2024-12-17",
  "guests": 2,
  "total_price": 9000.00
}

# DELETE booking
DELETE /api/bookings/:id
```

### Statistics

```bash
# GET statistics
GET /api/stats
```

### Health Check

```bash
# GET health status
GET /health
```

## 🔧 Jenkins CI/CD Pipeline

### การตั้งค่า Jenkins

1. **สร้าง Jenkins Job**
   - New Item → Pipeline
   - ตั้งชื่อ: `pattaya-hotel-booking`

2. **กำหนด Pipeline**
   - Definition: Pipeline script from SCM
   - SCM: Git
   - Repository URL: `your-repo-url`
   - Script Path: `Jenkinsfile`

3. **ตั้งค่า Auto Trigger**
   - Build Triggers → Poll SCM
   - Schedule: `H/5 * * * *` (ตรวจสอบทุก 5 นาที)

### Pipeline Stages

```
1. Checkout       → ดึงโค้ดจาก Git
2. Environment    → ตั้งค่า environment variables
3. Build          → Build Docker images
4. Stop Old       → หยุด containers เก่า
5. Deploy         → Deploy ด้วย docker-compose
6. Health Check   → ตรวจสอบสถานะของ services
7. Verify         → ยืนยันการ deploy
```

### Manual Pipeline Execution

```bash
# หรือรันด้วย Jenkins CLI
java -jar jenkins-cli.jar -s http://localhost:8080/ build pattaya-hotel-booking
```

## 🧪 การทดสอบ

### Health Checks

```bash
# Database
docker-compose exec database mysqladmin ping -h localhost -u root -p

# Backend API
curl http://localhost:3000/health

# Frontend
curl http://localhost/
```

### API Testing

```bash
# Get hotels
curl http://localhost:3000/api/hotels

# Get stats
curl http://localhost:3000/api/stats

# Create booking (example)
curl -X POST http://localhost:3000/api/bookings \
  -H "Content-Type: application/json" \
  -d '{
    "hotel_id": 1,
    "customer_name": "Test User",
    "customer_email": "test@email.com",
    "check_in": "2024-12-20",
    "check_out": "2024-12-22",
    "guests": 2,
    "total_price": 9000
  }'
```

## 📊 Database Schema

### Hotels Table

| Field | Type | Description |
|-------|------|-------------|
| id | INT | Primary key |
| name | VARCHAR(255) | ชื่อที่พัก |
| type | ENUM | 'hotel' หรือ 'pool_villa' |
| description | TEXT | รายละเอียด |
| location | VARCHAR(255) | ที่อยู่ |
| price_per_night | DECIMAL(10,2) | ราคาต่อคืน |
| max_guests | INT | จำนวนผู้เข้าพักสูงสุด |
| amenities | TEXT | สิ่งอำนวยความสะดวก |
| image_url | VARCHAR(500) | URL รูปภาพ |
| rating | DECIMAL(3,2) | คะแนน |

### Bookings Table

| Field | Type | Description |
|-------|------|-------------|
| id | INT | Primary key |
| hotel_id | INT | Foreign key to hotels |
| customer_name | VARCHAR(255) | ชื่อผู้จอง |
| customer_email | VARCHAR(255) | อีเมล |
| customer_phone | VARCHAR(20) | เบอร์โทร |
| check_in | DATE | วันเช็คอิน |
| check_out | DATE | วันเช็คเอาท์ |
| guests | INT | จำนวนผู้เข้าพัก |
| total_price | DECIMAL(10,2) | ราคารวม |
| status | ENUM | 'pending', 'confirmed', 'cancelled' |

## 🛑 การหยุดและลบระบบ

```bash
# หยุด containers
docker-compose down

# หยุดและลบ volumes
docker-compose down -v

# ลบ images
docker-compose down --rmi all
```

## 🔍 Troubleshooting

### ปัญหา Database Connection

```bash
# ตรวจสอบ logs
docker-compose logs database

# Restart database
docker-compose restart database
```

### ปัญหา Backend API

```bash
# ตรวจสอบ logs
docker-compose logs backend

# เข้าไปใน container
docker-compose exec backend sh
```

### ปัญหา Port ถูกใช้งาน

```bash
# ตรวจสอบ port ที่ใช้
netstat -tulpn | grep LISTEN

# เปลี่ยน port ใน docker-compose.yml
ports:
  - "8080:80"  # แทน 80:80
```

## 📝 Features

- ✅ แสดงรายการโรงแรมและพูลวิลล่า
- ✅ ระบบจองออนไลน์พร้อมเลือกจำนวนผู้เข้าพัก
- ✅ คำนวณราคาอัตโนมัติตามจำนวนคืน
- ✅ ตรวจสอบจำนวนผู้เข้าพักไม่เกินกำหนด
- ✅ แสดงสถิติการจองและรายได้
- ✅ Responsive Design
- ✅ Docker containerization
- ✅ CI/CD Pipeline with Jenkins
- ✅ Health checks
- ✅ Auto-deployment

## 📹 วิดีโอสาธิต

วิดีโอควรแสดง:
1. ✅ Jenkins Pipeline รันอัตโนมัติหลัง push commit
2. ✅ Build และ Deploy สำเร็จ
3. ✅ Health checks ผ่านทั้งหมด
4. ✅ เดโมการใช้งานเว็บแอป
5. ✅ การจองโรงแรม/พูลวิลล่า
6. ✅ ตรวจสอบ database มีข้อมูลเพิ่มขึ้น
7. ✅ แสดง API response

## 👨‍💻 ผู้พัฒนา

- **Name**: Your Name
- **Student ID**: 66XXXXXXXX
- **Subject**: DevOps & CI/CD

## 📄 License

MIT License

## 🙏 Acknowledgments

- Node.js & Express.js Community
- Docker Community
- Jenkins Community
- MySQL Community

---

**หมายเหตุ**: อย่าลืม commit และ push โค้ดขึ้น GitHub พร้อมกับเปลี่ยน `your_secure_password` เป็นรหัสผ่านที่ปลอดภัยใน production!

**สำคัญ**: ห้าม commit ไฟล์ `.env` ที่มีรหัสผ่านจริง ใช้ `.env.example` แทน!
