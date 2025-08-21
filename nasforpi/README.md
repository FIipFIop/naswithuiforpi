# Pi-NAS: Complete Raspberry Pi NAS Solution

Transform your Raspberry Pi into a powerful Network Attached Storage (NAS) server with modern web interface and seamless cross-platform access.

## ✨ Features

- 🌐 **Cross-Platform Access**: Windows (SMB), Mac (SMB), iOS (WebDAV), Web Interface
- 💻 **Modern Web Dashboard**: React + Tailwind CSS + ShadCN UI components
- ⚡ **FastAPI Backend**: High-performance Python REST API with SQLite database
- 👥 **Multi-User Support**: User management with role-based permissions
- 📁 **Complete File Management**: Upload, download, organize, share files and folders
- 📊 **System Monitoring**: Real-time CPU, memory, disk, and temperature monitoring
- 🔧 **One-Click Installation**: Automated setup script handles everything
- 🛡️ **Security First**: JWT authentication, user permissions, secure file access
- 🔄 **Auto-Backup**: Built-in backup scripts and scheduling
- 📱 **Mobile Optimized**: Responsive design works perfectly on phones and tablets

## 🚀 Quick Start

### Installation (5 minutes)
```bash
# Clone the repository
git clone https://github.com/your-username/pi-nas.git
cd pi-nas

# Run the installer (handles everything automatically)
sudo chmod +x installer/install.sh
sudo ./installer/install.sh
```

### First Access
1. **Web Interface**: Open `http://<your-pi-ip>` in any browser
2. **Default Login**: 
   - Username: `admin`
   - Password: `admin123`
   - ⚠️ **Change this immediately after first login!**

## 🖥️ How to Access Your Files

### 💾 Windows
1. Open File Explorer
2. Type in address bar: `\\<your-pi-ip>\pifiles`
3. Enter your Pi-NAS credentials

### 🍎 Mac  
1. Open Finder → Go → Connect to Server (⌘K)
2. Enter: `smb://<your-pi-ip>/pifiles`
3. Enter your Pi-NAS credentials

### 📱 iOS
1. Install "Documents by Readdle" (free) or use Files app
2. Add WebDAV connection: `http://<your-pi-ip>:8080/webdav`
3. Enter your Pi-NAS credentials

### 🤖 Android
1. Install "Solid Explorer" or similar file manager
2. Add WebDAV connection with same details as iOS

## 📋 Usage Guide

### Web Interface Features
- **📊 Dashboard**: System stats, storage usage, connected devices
- **📂 File Explorer**: Drag-and-drop uploads, folder management, file preview
- **👤 User Management**: Add/remove users, set permissions (admin only)
- **⚙️ Settings**: System configuration, password changes

### File Management
- **Upload**: Drag files to web interface or use "Upload Files" button
- **Download**: Click download icon or right-click files
- **Organize**: Create folders, move files, rename items
- **Share**: Access files from any connected device instantly

### Performance Tips
- Use ethernet connection for best speed
- Quality SD card recommended (Class 10, A1/A2)
- Monitor temperature in dashboard
- Regular backups with built-in script: `sudo /opt/pi-nas/backup.sh`

## 🛠️ System Requirements

- **Hardware**: Raspberry Pi 4/5 (4GB RAM recommended)
- **OS**: Raspberry Pi OS (Desktop or Lite)
- **Storage**: 32GB+ MicroSD card
- **Network**: Ethernet or WiFi connection
- **Dependencies**: Auto-installed by setup script

## 📁 Project Structure

```
pi-nas/
├── 🔧 installer/           # One-click installation script
├── 🐍 backend/             # FastAPI Python backend
│   ├── app/               # Application code
│   ├── requirements.txt   # Python dependencies
│   └── main.py           # API server entry point
├── ⚛️ frontend/            # React web interface
│   ├── src/              # React components and pages
│   ├── package.json      # Node.js dependencies
│   └── build/           # Production build output
├── ⚙️ config/             # Server configuration files
│   ├── smb.conf          # Samba/SMB settings
│   ├── webdav.conf       # WebDAV configuration
│   └── nginx.conf        # Web server settings
├── 🔄 services/           # Systemd service definitions
├── 📚 docs/               # Detailed documentation
├── 📖 USAGE.md           # Complete usage guide
└── 🔐 .env.example       # Configuration template
```

## 🚀 Installation

See [USAGE.md](USAGE.md) for complete installation and usage instructions.

## 📚 Documentation

- [📋 Usage Guide](USAGE.md) - Complete how-to guide
- [⚙️ Installation Guide](docs/INSTALLATION.md) - Detailed setup instructions
- [🔌 API Documentation](docs/API.md) - REST API reference

---

**⭐ Star this repo if Pi-NAS helped you build an awesome home server!**