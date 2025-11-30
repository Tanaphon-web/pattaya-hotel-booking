# 🔧 Jenkins Setup Guide

## การติดตั้ง Jenkins

### 1. ติดตั้ง Jenkins ด้วย Docker

```bash
# สร้าง network สำหรับ Jenkins
docker network create jenkins

# รัน Jenkins container
docker run -d \
  --name jenkins \
  --restart=on-failure \
  --network jenkins \
  -p 8080:8080 \
  -p 50000:50000 \
  -v jenkins_home:/var/jenkins_home \
  -v /var/run/docker.sock:/var/run/docker.sock \
  jenkins/jenkins:lts-jdk17
```

### 2. เข้าถึง Jenkins

1. เปิดเบราว์เซอร์ไปที่ `http://localhost:8080`
2. ดู initial admin password:
   ```bash
   docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
   ```
3. ติดตั้ง suggested plugins

### 3. ติดตั้ง Docker Plugin

1. ไป **Manage Jenkins** → **Manage Plugins**
2. ค้นหาและติดตั้ง:
   - Docker Pipeline
   - Docker plugin
   - Git plugin

### 4. สร้าง Jenkins Pipeline Job

1. **New Item** → ใส่ชื่อ `pattaya-hotel-booking` → เลือก **Pipeline**

2. **Configuration**:
   - Description: `Pattaya Hotel & Pool Villa Booking System`
   
3. **Build Triggers**:
   - ✅ Poll SCM
   - Schedule: `H/5 * * * *` (ตรวจสอบทุก 5 นาที)

4. **Pipeline**:
   - Definition: **Pipeline script from SCM**
   - SCM: **Git**
   - Repository URL: `https://github.com/yourusername/pattaya-hotel-booking.git`
   - Branch: `*/main` หรือ `*/master`
   - Script Path: `Jenkinsfile`

5. **Save**

### 5. การตั้งค่า Credentials (ถ้าใช้ Private Repository)

1. **Manage Jenkins** → **Manage Credentials**
2. **Global** → **Add Credentials**
3. Kind: **Username with password** หรือ **SSH Username with private key**
4. ใส่ข้อมูล GitHub credentials
5. ID: `github-credentials`

### 6. เพิ่ม Docker Permissions (Linux)

```bash
# ให้ Jenkins user สามารถใช้ Docker
docker exec -it jenkins bash
usermod -aG docker jenkins

# หรือบน host machine
sudo usermod -aG docker jenkins
sudo systemctl restart jenkins
```

## การใช้งาน Jenkins Pipeline

### รันด้วยตนเอง (Manual Build)

1. เข้า Jenkins dashboard
2. เลือก job `pattaya-hotel-booking`
3. คลิก **Build Now**
4. ดู **Console Output** เพื่อดู logs

### Auto Trigger จาก Git Push

Jenkins จะตรวจสอบ Git repository อัตโนมัติทุก 5 นาที และรัน pipeline เมื่อพบ commit ใหม่

### Webhook Trigger (Optional)

สำหรับ real-time trigger:

1. **Jenkins Configuration**:
   - Build Triggers → ✅ GitHub hook trigger for GITScm polling

2. **GitHub Repository Settings**:
   - Settings → Webhooks → Add webhook
   - Payload URL: `http://your-jenkins-url:8080/github-webhook/`
   - Content type: `application/json`
   - Events: Just the push event

## Pipeline Stages Explained

```
┌─────────────────┐
│   Checkout      │ ← ดึงโค้ดจาก Git
└────────┬────────┘
         │
┌────────▼────────┐
│ Environment     │ ← ตั้งค่า .env
└────────┬────────┘
         │
┌────────▼────────┐
│     Build       │ ← Build Docker images
└────────┬────────┘
         │
┌────────▼────────┐
│  Stop Old       │ ← หยุด containers เก่า
└────────┬────────┘
         │
┌────────▼────────┐
│    Deploy       │ ← Deploy ด้วย docker-compose
└────────┬────────┘
         │
┌────────▼────────┐
│  Health Check   │ ← ตรวจสอบ services
└────────┬────────┘
         │
┌────────▼────────┐
│    Verify       │ ← ยืนยันการ deploy
└─────────────────┘
```

## Monitoring & Logs

### ดู Pipeline Progress

1. คลิกที่ build number (เช่น #1, #2)
2. **Console Output** → ดู real-time logs
3. **Pipeline Steps** → ดูแต่ละ stage

### ดู Docker Logs

```bash
# จาก Jenkins console
docker-compose logs -f

# จาก host machine
cd /path/to/project
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f database
```

## Troubleshooting

### ปัญหา: Permission denied while trying to connect to Docker daemon

```bash
# แก้ไขโดยเพิ่ม Jenkins user เข้า docker group
sudo usermod -aG docker jenkins
sudo systemctl restart jenkins
```

### ปัญหา: Failed to connect to repository

1. ตรวจสอบ URL ของ Git repository
2. ตรวจสอบ credentials
3. ตรวจสอบ network connectivity

### ปัญหา: Build fails at Deploy stage

1. ตรวจสอบว่า Docker daemon รันอยู่
2. ตรวจสอบว่ามี disk space เพียงพอ
3. ดู logs: `docker-compose logs`

### ปัญหา: Health check fails

1. เพิ่มเวลารอใน Jenkinsfile
2. ตรวจสอบ ports ไม่ถูกใช้โดยโปรแกรมอื่น
3. ตรวจสอบ .env มีค่าถูกต้อง

## Best Practices

1. **ใช้ .env.example**: อย่า commit รหัสผ่านจริง
2. **Tag Docker images**: ใช้ version tags
3. **Backup Jenkins config**: `/var/jenkins_home`
4. **Monitor resources**: เช็ค CPU/Memory usage
5. **Clean old builds**: ตั้งค่า "Discard Old Builds"

## Environment Variables in Jenkins

ถ้าต้องการใช้ Jenkins credentials:

```groovy
environment {
    DB_PASSWORD = credentials('db-password')
}
```

จากนั้นเพิ่ม credentials ใน Jenkins:
1. Manage Jenkins → Manage Credentials
2. Add Credentials → Secret text
3. ID: `db-password`
4. Secret: รหัสผ่านจริง

## คำสั่งที่มีประโยชน์

```bash
# ดู Jenkins logs
docker logs -f jenkins

# Restart Jenkins
docker restart jenkins

# Backup Jenkins home
docker cp jenkins:/var/jenkins_home ./jenkins-backup

# Restore Jenkins home
docker cp ./jenkins-backup jenkins:/var/jenkins_home
```

## การทดสอบ Jenkinsfile ก่อน Push

```bash
# ใช้ Jenkins Pipeline Linter (ถ้ามี)
curl -X POST \
  -H "Content-Type: application/xml" \
  --data-binary @Jenkinsfile \
  http://localhost:8080/pipeline-model-converter/validate

# หรือใช้ replay feature ใน Jenkins UI
```

---

**หมายเหตุ**: อย่าลืม backup Jenkins configuration และ jobs เป็นประจำ!
