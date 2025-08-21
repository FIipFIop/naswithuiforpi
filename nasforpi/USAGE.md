# Pi-NAS Usage Guide

Complete guide on how to use your Pi-NAS after installation.

## 🚀 First Time Setup

### 1. Access the Web Interface
After installation, open your browser and go to:
```
http://<your-pi-ip-address>
```

**Find your Pi's IP address:**
```bash
hostname -I
```

### 2. Initial Login
- **Username**: `admin`
- **Password**: `admin123`

⚠️ **IMPORTANT**: Change this password immediately after first login!

## 📱 Accessing from Different Devices

### Windows (File Explorer)
1. Open **File Explorer**
2. In the address bar, type: `\\<pi-ip-address>\pifiles`
3. Enter credentials when prompted

### Mac (Finder)
1. Open **Finder**
2. Press `⌘K` (or Go → Connect to Server)
3. Enter: `smb://<pi-ip-address>/pifiles`
4. Enter credentials when prompted

### iOS (WebDAV)
1. Install "Documents by Readdle" (free) or use Files app
2. Add WebDAV connection: `http://<pi-ip-address>:8080/webdav`
3. Enter your Pi-NAS credentials

## 🛠️ Troubleshooting

### Can't Access Web Interface
1. Check Pi is powered on: `ping <pi-ip-address>`
2. Check nginx service: `sudo systemctl status nginx`
3. Restart if needed: `sudo systemctl restart nginx`

### SMB/Windows Share Not Working
1. Check Samba service: `sudo systemctl status smbd`
2. Restart Samba: `sudo systemctl restart smbd`

### Get System Info
```bash
# Pi model and temperature
cat /proc/cpuinfo | grep Model
vcgencmd measure_temp

# Network and storage
hostname -I
df -h
```

## 📞 Getting Help

Check these logs for errors:
```bash
# System logs
sudo journalctl -u pi-nas-api -n 50

# Samba logs
sudo tail -f /var/log/samba/log.smbd
```

---

For detailed documentation, see the project files and README.md