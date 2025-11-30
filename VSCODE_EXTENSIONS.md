# 📋 VS Code Extensions - Quick Reference

## ⚡ Quick Install

### Auto Install (ง่ายที่สุด)
```bash
# Linux/Mac
./install-vscode-extensions.sh

# Windows
install-vscode-extensions.bat
```

### Manual Install (ทีละตัว)
เปิด VS Code → กด `Ctrl+Shift+X` → ค้นหาและติดตั้ง:

## 🔴 Extensions ที่จำเป็น (15 ตัว)

### Docker & Containers
- ✅ **Docker** - จัดการ containers, images

### Git
- ✅ **GitLens** - ดูประวัติโค้ด
- ✅ **Git Graph** - Visualize git

### JavaScript/Node.js
- ✅ **ESLint** - Code linting
- ✅ **Prettier** - Code formatting
- ✅ **npm Intellisense** - Autocomplete modules
- ✅ **Path Intellisense** - Autocomplete paths

### Database
- ✅ **MySQL** - Database client
- ✅ **SQLTools** - Query runner
- ✅ **SQLTools MySQL/MariaDB** - MySQL driver

### Markdown
- ✅ **Markdown All in One** - Markdown support

### Remote Development
- ✅ **Remote - Containers** - Develop in containers

### Productivity
- ✅ **Auto Rename Tag** - HTML tag renaming
- ✅ **indent-rainbow** - Colorize indentation
- ✅ **Live Server** - Local dev server

---

## 🎯 Extension IDs (สำหรับติดตั้งเร็ว)

```bash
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
code --install-extension oderwat.indent-rainbow
code --install-extension ritwickdey.LiveServer
```

---

## 📁 ไฟล์ Configuration ที่มี

โปรเจกต์มีไฟล์ configuration พร้อมใช้งานแล้ว:

- ✅ `.vscode/extensions.json` - รายการ extensions แนะนำ
- ✅ `.vscode/settings.json` - การตั้งค่า editor
- ✅ `.vscode/launch.json` - Debug configuration
- ✅ `.vscode/tasks.json` - Tasks สำเร็จรูป

---

## 🚀 การใช้งานหลัง Install

### 1. เปิดโปรเจกต์
```bash
code .
```

### 2. VS Code จะแจ้งเตือน
"This workspace has extension recommendations"
→ คลิก **Install All**

### 3. พร้อมใช้งาน! 🎉
- Docker management: คลิก Docker icon
- Git: คลิก Source Control icon  
- Database: คลิก SQLTools icon
- Debug: กด F5

---

## 💡 Keyboard Shortcuts ที่ควรรู้

| Shortcut | Function |
|----------|----------|
| `Ctrl+Shift+P` | Command Palette |
| `Ctrl+P` | Quick Open File |
| `Ctrl+Shift+X` | Extensions |
| `Ctrl+J` | Toggle Terminal |
| `F5` | Start Debugging |
| `Ctrl+B` | Toggle Sidebar |

---

## 🔧 Troubleshooting

### Extensions ไม่ทำงาน?
1. Reload window: `Ctrl+Shift+P` → "Reload Window"
2. Restart VS Code
3. ตรวจสอบ Output: `View > Output`

### Docker extension ไม่เห็น containers?
1. เปิด Docker Desktop
2. Reload VS Code

---

**📖 อ่านคู่มือเต็ม**: [VSCODE_SETUP.md](VSCODE_SETUP.md)
