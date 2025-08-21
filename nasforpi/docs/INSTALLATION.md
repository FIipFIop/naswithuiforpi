# Pi-NAS Installation Guide

Complete step-by-step installation guide for Pi-NAS on Raspberry Pi.

## Prerequisites

- Raspberry Pi 4 or 5 (4GB RAM recommended)
- MicroSD card (32GB+ recommended)
- Raspberry Pi OS (Desktop or Lite)
- Internet connection
- SSH access (for headless setup)

## Quick Installation

1. **Download and prepare**
   ```bash
   git clone <your-repo-url> pi-nas
   cd pi-nas
   ```

2. **Run installer**
   ```bash
   sudo chmod +x installer/install.sh
   sudo ./installer/install.sh
   ```

3. **Access your NAS**
   - Web Interface: `http://<pi-ip-address>`
   - Default login: admin / admin123

## Manual Installation Steps

### 1. System Update
```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Install Dependencies
```bash
sudo apt install -y python3 python3-pip python3-venv nodejs npm nginx samba apache2
```

### 3. Create User and Directories
```bash
sudo useradd -r -s /bin/false pi-nas
sudo mkdir -p /opt/pi-nas/{backend,frontend,data,config}
sudo chown -R pi-nas:pi-nas /opt/pi-nas
```

### 4. Backend Setup
```bash
cd /opt/pi-nas/backend
sudo -u pi-nas python3 -m venv venv
sudo -u pi-nas ./venv/bin/pip install -r requirements.txt
```

### 5. Frontend Setup
```bash
cd /opt/pi-nas/frontend
sudo -u pi-nas npm install
sudo -u pi-nas npm run build
```

## Platform Access

### Windows
1. Open File Explorer
2. In address bar, type: `\\<pi-ip-address>\pifiles`
3. Enter credentials: admin / admin123

### Mac
1. Open Finder
2. Go → Connect to Server (⌘K)
3. Enter: `smb://<pi-ip-address>/pifiles`
4. Enter credentials: admin / admin123

### iOS
1. Install a WebDAV client (Documents by Readdle recommended)
2. Add new connection:
   - Protocol: WebDAV
   - Server: `<pi-ip-address>:8080`
   - Path: `/webdav`
   - Username: admin
   - Password: admin123

## Troubleshooting

### Service Status Check
```bash
sudo systemctl status pi-nas-api
sudo systemctl status nginx
sudo systemctl status smbd
sudo systemctl status apache2
```

### View Logs
```bash
# Application logs
journalctl -u pi-nas-api -f

# Nginx logs
sudo tail -f /var/log/nginx/error.log
```

### Common Issues

**Web interface not accessible**
- Check nginx status: `sudo systemctl status nginx`
- Verify port 80 is open: `sudo netstat -tlnp | grep :80`

**SMB share not accessible**
- Check Samba status: `sudo systemctl status smbd`
- Test configuration: `sudo testparm`

## Updates

### Update Pi-NAS
```bash
cd pi-nas
git pull
sudo ./installer/install.sh
```