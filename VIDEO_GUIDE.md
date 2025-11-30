# 📹 คู่มือการทำวิดีโอสาธิต

## สิ่งที่ต้องแสดงในวิดีโอ

### 1. แนะนำโปรเจกต์ (30 วินาที)

- แสดงหน้าจอ README.md
- อธิบายโครงสร้างโปรเจกต์
- แสดง tech stack ที่ใช้

### 2. Jenkins CI/CD Pipeline (3-4 นาที)

#### a. แสดง Jenkins Dashboard
```
- เปิด http://localhost:8080
- แสดง job "pattaya-hotel-booking"
- แสดง build history
```

#### b. Trigger Build ด้วย Git Push
```bash
# ทำการแก้ไขไฟล์ (เช่น แก้ README.md)
echo "# Updated at $(date)" >> README.md

# Commit และ Push
git add .
git commit -m "Test Jenkins auto-trigger"
git push origin main
```

#### c. แสดง Pipeline กำลังรัน
```
- กลับไปที่ Jenkins
- แสดงว่า Jenkins detect commit ใหม่
- คลิกเข้าดู build ที่กำลังรัน
- แสดง Console Output real-time
```

#### d. แสดงแต่ละ Stage
```
✓ Checkout       - ดึงโค้ดจาก Git
✓ Environment    - ตั้งค่า environment
✓ Build          - Build Docker images
✓ Stop Old       - หยุด containers เก่า
✓ Deploy         - Deploy ด้วย docker-compose
✓ Health Check   - ตรวจสอบ services
✓ Verify         - ยืนยันการ deploy สำเร็จ
```

### 3. สาธิตการใช้งานเว็บแอป (3-4 นาที)

#### a. แสดงหน้าหลัก
```
- เปิด http://localhost
- แสดงสถิติด้านบน (ที่พัก, การจอง, รายได้)
- แสดงรายการโรงแรมและพูลวิลล่าทั้ง 5 แห่ง
```

#### b. เดโมการจองโรงแรม
```
1. คลิกปุ่ม "จองเลย" ที่โรงแรม Hilton Pattaya
2. กรอกฟอร์มจอง:
   - ชื่อ: สมชาย ทดสอบ
   - อีเมล: somchai@test.com
   - เบอร์โทร: 081-234-5678
   - วันเช็คอิน: วันนี้ + 7 วัน
   - วันเช็คเอาท์: วันนี้ + 9 วัน (2 คืน)
   - จำนวนคน: 2
3. แสดงการคำนวณราคาอัตโนมัติ
4. กดยืนยันการจอง
5. แสดงข้อความสำเร็จ
```

#### c. เดโมการจองพูลวิลล่า
```
1. คลิกปุ่ม "จองเลย" ที่ Luxury Ocean View Pool Villa
2. กรอกฟอร์มจอง:
   - ชื่อ: นภา พูลวิลล่า
   - อีเมล: napa@test.com
   - จำนวนคน: 6 (แสดงว่ารองรับได้สูงสุด 8)
   - วันเช็คอิน: วันนี้ + 10 วัน
   - วันเช็คเอาท์: วันนี้ + 13 วัน (3 คืน)
3. กดยืนยันการจอง
```

#### d. ทดสอบ Validation
```
1. ลองใส่จำนวนคนเกินกำหนด
2. แสดง error message
3. ลองเลือกวันที่ไม่ถูกต้อง (check-out ก่อน check-in)
```

#### e. แสดงรายการจอง
```
1. คลิกแท็บ "รายการจอง"
2. แสดงตารางการจองทั้งหมด
3. แสดงข้อมูล:
   - รหัสการจอง
   - ชื่อที่พัก
   - ผู้จอง
   - วันเช็คอิน/เอาท์
   - จำนวนคน
   - ราคา
   - สถานะ (confirmed)
```

#### f. ตรวจสอบสถิติอัพเดท
```
1. กลับไปหน้าแรก
2. แสดงว่าสถิติเพิ่มขึ้น:
   - การจองเพิ่มขึ้น
   - รายได้เพิ่มขึ้น
```

### 4. แสดง API Endpoints (2 นาที)

เปิด Terminal/Postman:

```bash
# Health check
curl http://localhost:3000/health

# Get all hotels
curl http://localhost:3000/api/hotels | jq

# Get stats
curl http://localhost:3000/api/stats | jq

# Get all bookings
curl http://localhost:3000/api/bookings | jq
```

### 5. แสดง Database (2 นาที)

```bash
# เข้าสู่ MySQL container
docker-compose exec database mysql -u root -prootpassword123 hotel_booking

# แสดงตาราง
SHOW TABLES;

# แสดงข้อมูลโรงแรม
SELECT id, name, type, price_per_night, max_guests FROM hotels;

# แสดงการจองล่าสุด
SELECT b.id, h.name, b.customer_name, b.check_in, b.check_out, b.guests, b.total_price 
FROM bookings b 
JOIN hotels h ON b.hotel_id = h.id 
ORDER BY b.created_at DESC 
LIMIT 5;

# นับจำนวนการจอง
SELECT COUNT(*) as total_bookings FROM bookings;
```

### 6. แสดง Docker Containers (1 นาที)

```bash
# แสดง containers ที่รันอยู่
docker-compose ps

# แสดง logs
docker-compose logs --tail=20 backend

# แสดง resource usage
docker stats --no-stream
```

### 7. สรุป (30 วินาที)

- สรุปฟีเจอร์ที่สำคัญ
- แสดง GitHub repository
- ขอบคุณที่รับชม

## เครื่องมือแนะนำสำหรับการบันทึกวิดีโอ

### Windows
- **OBS Studio** (ฟรี)
- **Camtasia** (มีค่าใช้จ่าย)
- **Xbox Game Bar** (built-in)

### macOS
- **QuickTime Player** (ฟรี, built-in)
- **ScreenFlow** (มีค่าใช้จ่าย)
- **OBS Studio** (ฟรี)

### Linux
- **OBS Studio** (ฟรี)
- **SimpleScreenRecorder** (ฟรี)
- **Kazam** (ฟรี)

## คำแนะนำในการบันทึก

1. **เตรียมสคริปต์**: เขียนสิ่งที่จะพูดไว้ก่อน
2. **ทำความสะอาดหน้าจอ**: ปิด tabs/แอปที่ไม่เกี่ยวข้อง
3. **ทดสอบก่อน**: รัน pipeline และเว็บแอปให้แน่ใจว่าทำงาน
4. **จัดเตรียม Terminal**: เปิด terminals ที่ต้องใช้ไว้
5. **ความละเอียด**: บันทึกที่ 1080p (1920x1080)
6. **เสียง**: ใช้ไมค์ที่ดี พูดช้าๆ ชัดเจน
7. **ความยาว**: 10-15 นาที (ไม่ควรเกิน 20 นาที)

## Checklist ก่อนบันทึก

- [ ] Jenkins รันอยู่และ accessible
- [ ] Docker containers ทำงานปกติ
- [ ] Database มีข้อมูล seed
- [ ] Frontend แสดงผลถูกต้อง
- [ ] API ทุก endpoint ทำงาน
- [ ] Git repository เตรียมพร้อม
- [ ] เตรียม test data สำหรับการจอง
- [ ] ทดลองรัน pipeline อย่างน้อย 1 ครั้ง
- [ ] เตรียม terminal commands
- [ ] ปิดโปรแกรมที่ไม่จำเป็น

## Script ตัวอย่าง

```
สวัสดีครับ วันนี้ผมจะนำเสนอระบบจองโรงแรมและพูลวิลล่าพัทยา
ซึ่งเป็นโปรเจกต์ที่ใช้ Docker และ Jenkins สำหรับ CI/CD

ขั้นแรก ผมจะแสดงการทำงานของ Jenkins Pipeline
ตอนนี้ผมจะทำการ push commit ใหม่ไปที่ GitHub...
[แสดงการ push]

กลับมาที่ Jenkins คุณจะเห็นว่า Pipeline เริ่มทำงานอัตโนมัติ...
[แสดง pipeline stages]

ต่อไป เรามาดูการใช้งานเว็บแอปกัน...
[เดโมการจอง]

สุดท้าย ผมจะแสดงว่าข้อมูลถูกบันทึกใน database จริง...
[แสดง database]

ขอบคุณครับที่รับชม
```

## การอัพโหลดวิดีโอ

### YouTube (แนะนำ)
1. Upload as Unlisted
2. ชื่อ: "ระบบจองโรงแรมพัทยา - CI/CD with Docker & Jenkins"
3. Description: ใส่ link GitHub
4. Tags: docker, jenkins, cicd, nodejs, mysql

### Google Drive
1. Upload video file
2. Set sharing: Anyone with the link
3. Copy shareable link

---

**หมายเหตุ**: อย่าลืมใส่ลิงก์วิดีโอในไฟล์ README.md หลังจากอัพโหลดแล้ว!
