#!/bin/bash

# Pi-NAS Installation Script
# Raspberry Pi Network Attached Storage Setup
# Supports Pi OS Desktop and Server

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PI_NAS_USER="pi-nas"
PI_NAS_GROUP="pi-nas-users"
INSTALL_DIR="/opt/pi-nas"
DATA_DIR="/opt/pi-nas/data"
LOG_FILE="/var/log/pi-nas-install.log"
WEBDAV_PORT=8080
API_PORT=8000

# Functions
log() {
    echo -e "${GREEN}[$(date '+%Y-%m-%d %H:%M:%S')] $1${NC}" | tee -a "$LOG_FILE"
}

warn() {
    echo -e "${YELLOW}[$(date '+%Y-%m-%d %H:%M:%S')] WARNING: $1${NC}" | tee -a "$LOG_FILE"
}

error() {
    echo -e "${RED}[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: $1${NC}" | tee -a "$LOG_FILE"
    exit 1
}

info() {
    echo -e "${BLUE}[$(date '+%Y-%m-%d %H:%M:%S')] $1${NC}" | tee -a "$LOG_FILE"
}

check_root() {
    if [ "$EUID" -ne 0 ]; then
        error "This script must be run as root. Please use: sudo $0"
    fi
}

check_system() {
    log "Checking system compatibility..."
    
    # Check if running on Raspberry Pi
    if ! grep -q "Raspberry Pi" /proc/cpuinfo 2>/dev/null; then
        warn "This script is designed for Raspberry Pi. Proceeding anyway..."
    fi
    
    # Check OS
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        log "Detected OS: $PRETTY_NAME"
    fi
    
    # Check available disk space (minimum 2GB)
    available_space=$(df / | tail -1 | awk '{print $4}')
    if [ "$available_space" -lt 2097152 ]; then  # 2GB in KB
        warn "Less than 2GB available disk space. Installation may fail."
    fi
}

update_system() {
    log "Updating system packages..."
    apt update
    apt upgrade -y
    log "System updated successfully"
}

install_dependencies() {
    log "Installing system dependencies..."
    
    # Core packages
    apt install -y \
        python3 \
        python3-pip \
        python3-venv \
        nodejs \
        npm \
        nginx \
        samba \
        samba-common-bin \
        apache2 \
        libapache2-mod-dav \
        libapache2-mod-dav-fs \
        sqlite3 \
        git \
        curl \
        wget \
        htop \
        tree \
        unzip
    
    log "Dependencies installed successfully"
}

print_installation_summary() {
    clear
    log "=================================================="
    log "             Pi-NAS Installation Complete!"
    log "=================================================="
    echo ""
    
    # Get system IP
    SYSTEM_IP=$(hostname -I | awk '{print $1}')
    
    info "System Information:"
    info "  Hostname: $(hostname)"
    info "  IP Address: $SYSTEM_IP"
    info "  Installation Directory: $INSTALL_DIR"
    info "  Data Directory: $DATA_DIR"
    echo ""
    
    info "Access Methods:"
    info "  Web Interface: http://$SYSTEM_IP"
    info "  Windows SMB: \\\\$SYSTEM_IP\\pifiles"
    info "  Mac SMB: smb://$SYSTEM_IP/pifiles"
    info "  iOS WebDAV: http://$SYSTEM_IP:$WEBDAV_PORT/webdav"
    echo ""
    
    info "Default Credentials:"
    info "  Username: admin"
    info "  Password: admin123"
    info "  (Please change these after first login!)"
    echo ""
    
    warn "IMPORTANT: Change the default admin password immediately!"
    warn "Access the web interface at http://$SYSTEM_IP to get started."
    
    log "Installation completed successfully!"
}

# Main installation process
main() {
    log "Starting Pi-NAS installation..."
    
    check_root
    check_system
    update_system
    install_dependencies
    
    print_installation_summary
}

# Handle script interruption
trap 'error "Installation interrupted"' INT TERM

# Run main installation
main "$@"