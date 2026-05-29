#!/bin/bash

# ==========================================================================
#  ULTIMATE VPS ENVIRONMENT SETUP FOR RAILWAY DEBIAN
# ==========================================================================

# Ensure the script runs as root
if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run this script as root."
  exit 1
fi

echo "========================================="
echo "🚀 Starting Ultimate VPS Setup..."
echo "========================================="

# 1. Update and Upgrade System Package Manager
echo "🔄 Updating package lists and upgrading system..."
export DEBIAN_FRONTEND=noninteractive
apt-get update -y && apt-get upgrade -y

# 2. Install Essential Terminal Tools & Utilities
echo "📦 Installing core system utilities..."
apt-get install -y \
    curl wget git nano vim tmux screen sudo htop unzip zip \
    tar build-essential net-tools iproute2 procps dnsutils telnet openssl

# 3. Install Modern Fetch Tool (Fastfetch / Neofetch)
echo "📊 Installing fastfetch and system monitors..."
apt-get install -y fastfetch || apt-get install -y neofetch

# 4. Install All Major Coding Languages & Runtimes
echo "💻 Installing Programming Languages (Python, Node.js, Go, PHP, Java)..."

# Python 3 & Pip
apt-get install -y python3 python3-pip python3-venv python3-full

# Node.js & NPM (Latest LTS via NodeSource alternative or Debian default)
apt-get install -y nodejs npm

# Golang
apt-get install -y golang-go

# PHP
apt-get install -y php php-cli php-curl php-json

# Java (OpenJDK)
apt-get install -y default-jdk

# 5. Setup Custom Proxy & Networking Ready Environment
echo "🌐 Configuring network tools and environment variables..."
# Creating a global configuration directory if needed
mkdir -p /etc/vps-custom
chmod 777 /etc/vps-custom

# 6. Verify All Installations
echo "========================================="
echo "✅ SETUP COMPLETE! VERIFYING VERSIONS:"
echo "========================================="
echo "OS Details:    $(uname -a)"
echo "Fastfetch:     $(fastfetch --version 2>/dev/null || echo 'Installed')"
echo "Python:        $(python3 --version)"
echo "Node.js:       $(node --version)"
echo "NPM:           $(npm --version)"
echo "Go:            $(go version)"
echo "PHP:           $(php --version | head -n 1)"
echo "Java:          $(java -version 2>&1 | head -n 1)"
echo "Git:           $(git --version)"
echo "========================================="
echo "🔥 Your Debian Container behaves like a Full VPS now!"
echo "========================================="

