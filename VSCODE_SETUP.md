# 🔧 VS Code Setup Guide

## 📦 Required Software

### 1. VS Code
- ดาวน์โหลด: https://code.visualstudio.com/

### 2. Node.js
- ดาวน์โหลด: https://nodejs.org/ (LTS version)
- ตรวจสอบ: `node --version` และ `npm --version`

### 3. Docker Desktop
- ดาวน์โหลด: https://www.docker.com/products/docker-desktop/
- ตรวจสอบ: `docker --version` และ `docker-compose --version`

### 4. Git
- ดาวน์โหลด: https://git-scm.com/
- ตรวจสอบ: `git --version`

---

## 🔌 VS Code Extensions

### วิธีติดตั้ง Extensions

#### วิธีที่ 1: จาก VS Code (แนะนำ)
1. เปิด VS Code
2. กด `Ctrl+Shift+X` (Windows/Linux) หรือ `Cmd+Shift+X` (Mac)
3. ค้นหา extension name
4. คลิก **Install**

#### วิธีที่ 2: จาก Command Line
```bash
# ติดตั้งทีเดียวทั้งหมด
code --install-extension ms-azuretools.vscode-docker
code --install-extension eamodio.gitlens
code --install-extension mhutchie.git-graph
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension christian-kohler.npm-intellisense
code --install-extension christian-kohler.path-intellisense
code --install-extension cweijan.vscode-mysql-client2
code --install-extension mtxr.sqltools
code --install-extension mtxr.sqltools-driver-mysql
code --install-extension yzhang.markdown-all-in-one
code --install-extension ms-vscode-remote.remote-containers
code --install-extension formulahendry.auto-rename-tag
code --install-extension ritwickdey.LiveServer
```

#### วิธีที่ 3: Auto Install (แนะนำที่สุด)
1. เปิดโปรเจกต์ใน VS Code
2. VS Code จะแจ้งเตือน "This workspace has extension recommendations"
3. คลิก **Install All**

---

## 📋 Extension List

### 🔴 Essential (จำเป็น)

#### Docker & Containers
- **Docker** (ms-azuretools.vscode-docker)
  - จัดการ Docker containers, images, networks
  - Docker Compose support
  - Dockerfile syntax highlighting

#### Git & Version Control
- **GitLens** (eamodio.gitlens)
  - ดูประวัติการแก้ไขโค้ด
  - Blame annotations
  - File history
  
- **Git Graph** (mhutchie.git-graph)
  - Visualize Git history
  - Interactive graph

#### JavaScript/Node.js
- **ESLint** (dbaeumer.vscode-eslint)
  - JavaScript linting
  - Code quality checks

- **Prettier** (esbenp.prettier-vscode)
  - Code formatting
  - Auto format on save

- **npm Intellisense** (christian-kohler.npm-intellisense)
  - Autocomplete npm modules
  
- **Path Intellisense** (christian-kohler.path-intellisense)
  - Autocomplete file paths

#### Database
- **MySQL** (cweijan.vscode-mysql-client2)
  - Connect to MySQL
  - Run queries
  - Database explorer

- **SQLTools** (mtxr.sqltools)
  - Database management
  - Query runner

- **SQLTools MySQL/MariaDB** (mtxr.sqltools-driver-mysql)
  - MySQL driver for SQLTools

#### Markdown
- **Markdown All in One** (yzhang.markdown-all-in-one)
  - Keyboard shortcuts
  - Table of contents
  - Auto preview

---

### 🟡 Recommended (แนะนำ)

#### Remote Development
- **Remote - Containers** (ms-vscode-remote.remote-containers)
  - Develop inside Docker containers
  - DevContainer support

#### Productivity
- **Auto Rename Tag** (formulahendry.auto-rename-tag)
  - Auto rename HTML/XML tags

- **Live Server** (ritwickdey.LiveServer)
  - Launch local development server
  - Live reload

- **indent-rainbow** (oderwat.indent-rainbow)
  - Colorize indentation levels

#### Jenkins/CI-CD
- **Groovy** (nikolovegor.vscode-groovy)
  - Syntax highlighting for Jenkinsfile

---

## ⚙️ การตั้งค่า VS Code

### 1. เปิดโปรเจกต์
```bash
cd pattaya-hotel-booking
code .
```

### 2. ติดตั้ง Extensions
- VS Code จะแจ้งเตือนให้ติดตั้ง recommended extensions
- คลิก **Install All**

### 3. ตั้งค่า Settings
ไฟล์ `.vscode/settings.json` ถูกสร้างไว้แล้ว ซึ่งมีการตั้งค่า:
- ✅ Format on save
- ✅ Auto save
- ✅ Tab size: 2
- ✅ Word wrap
- ✅ ESLint enable

### 4. ตั้งค่า Debug
ไฟล์ `.vscode/launch.json` ถูกสร้างไว้แล้ว สามารถ debug:
- Backend API (Node.js)
- Frontend (Chrome)

### 5. ตั้งค่า Tasks
ไฟล์ `.vscode/tasks.json` มี tasks สำเร็จรูป:
- Docker Build
- Docker Up/Down
- Start Backend
- Run Tests

---

## 🚀 การใช้งาน

### Debug Backend
1. กด `F5` หรือ `Run > Start Debugging`
2. เลือก "Debug Backend"
3. ตั้ง breakpoints ในโค้ด
4. Debug ได้เลย

### Run Tasks
1. กด `Ctrl+Shift+P` (Windows/Linux) หรือ `Cmd+Shift+P` (Mac)
2. พิมพ์ "Tasks: Run Task"
3. เลือก task ที่ต้องการ เช่น "Docker: Up"

### Docker Management
1. คลิกไอคอน Docker ที่ sidebar ซ้าย
2. ดู containers, images, networks, volumes
3. Right-click เพื่อจัดการ (start, stop, remove, logs)

### Git Management
1. คลิกไอคอน Source Control ที่ sidebar ซ้าย
2. ดู changes, stage, commit, push/pull
3. ใช้ GitLens เพื่อดู file history

### Database Connection
1. คลิกไอคอน SQLTools ที่ sidebar ซ้าย
2. Add Connection:
   - Connection name: `Hotel Booking DB`
   - Server: `localhost`
   - Port: `3306`
   - Database: `hotel_booking`
   - Username: `root`
   - Password: `rootpassword123`
3. Connect และรัน queries

---

## 🎨 Theme & Appearance (Optional)

### Recommended Themes
- **One Dark Pro** (zguolee.one-dark-pro-monokai)
- **Material Theme** (equinusocio.vsc-material-theme)
- **Dracula Official** (dracula-theme.theme-dracula)

### Icon Themes
- **Material Icon Theme** (pkief.material-icon-theme)
- **vscode-icons** (vscode-icons-team.vscode-icons)

ติดตั้ง:
```bash
code --install-extension zguolee.one-dark-pro-monokai
code --install-extension pkief.material-icon-theme
```

---

## 🔍 Keyboard Shortcuts

### ทั่วไป
- `Ctrl+Shift+P` - Command Palette
- `Ctrl+P` - Quick Open File
- `Ctrl+B` - Toggle Sidebar
- `Ctrl+J` - Toggle Terminal
- `Ctrl+Shift+E` - Explorer
- `Ctrl+Shift+F` - Search
- `Ctrl+Shift+G` - Source Control
- `Ctrl+Shift+D` - Debug

### Docker
- `Ctrl+Shift+P` → "Docker" - Docker commands

### Git
- `Ctrl+Shift+G` - Git panel
- `Ctrl+Enter` - Commit

### Terminal
- `Ctrl+` ` (backtick) - Toggle Terminal
- `Ctrl+Shift+` ` - New Terminal

---

## 📚 Useful VS Code Features

### 1. Multi-Cursor Editing
- `Alt+Click` - Add cursor
- `Ctrl+Alt+Up/Down` - Add cursor above/below

### 2. Search & Replace
- `Ctrl+F` - Find
- `Ctrl+H` - Replace
- `Ctrl+Shift+F` - Find in Files

### 3. IntelliSense
- `Ctrl+Space` - Trigger suggestions
- Auto-complete for:
  - npm modules
  - file paths
  - JavaScript/Node.js APIs

### 4. Integrated Terminal
- Multiple terminals support
- Split terminals
- Run commands directly

---

## 🐛 Troubleshooting

### Extension ไม่ทำงาน
1. Reload VS Code: `Ctrl+Shift+P` → "Developer: Reload Window"
2. ลบและติดตั้งใหม่
3. ตรวจสอบ output: `View > Output`

### Docker Extension ไม่เห็น containers
1. ตรวจสอบ Docker Desktop รันอยู่
2. Reload window
3. ตรวจสอบ settings: `docker.host`

### ESLint/Prettier ไม่ทำงาน
1. ติดตั้ง dependencies: `npm install` ใน backend/
2. Enable format on save
3. ตั้งค่า default formatter เป็น Prettier

---

## ✅ Checklist

- [ ] ติดตั้ง VS Code
- [ ] ติดตั้ง Node.js
- [ ] ติดตั้ง Docker Desktop
- [ ] ติดตั้ง Git
- [ ] เปิดโปรเจกต์ใน VS Code
- [ ] ติดตั้ง Extensions ทั้งหมด
- [ ] ตรวจสอบ settings.json
- [ ] ทดสอบ Docker extension
- [ ] ทดสอบ Git integration
- [ ] ทดสอบ Database connection
- [ ] พร้อมเขียนโค้ด! 🎉

---

## 🎯 Tips

1. ใช้ **Command Palette** (`Ctrl+Shift+P`) บ่อยๆ
2. เรียนรู้ keyboard shortcuts
3. ใช้ **Multi-cursor** editing
4. ใช้ **IntelliSense** (Ctrl+Space)
5. ใช้ **Tasks** สำหรับ repetitive commands
6. ใช้ **Debug** แทน console.log
7. ใช้ **Git Graph** เพื่อดู history

---

**Happy Coding! 🚀**
