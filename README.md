# 🐧 Linux VPS Setup for MetaTrader 5 📈

This GitHub repo will help you run MT5 on a Linux VPS using Docker, KasmVNC, and Wine for algorithmic trading.

## 📑 Table of Contents

- [🐧 Linux VPS Setup for MetaTrader 5 📈](#-linux-vps-setup-for-metatrader-5-)
  - [📑 Table of Contents](#-table-of-contents)
  - [📋 Prerequisites](#-prerequisites)
  - [⚙️ Setup Instructions](#️-setup-instructions)
  - [🔧 Maintenance](#-maintenance)
    - [🖥️ Monitor Deployment](#️-monitor-deployment)
    - [📦 Container Management](#-container-management)
    - [🛠️ Troubleshooting Commands](#️-troubleshooting-commands)
  - [💰 Support the Project](#-support-the-project)

## 📋 Prerequisites

1. 🖥️ A Linux Ubuntu VPS with sudo or root access
2. 🏗️ The VPS should use an x86_64 architecture, not an ARM architecture
3. 📥 Git pre-installed on the system
4. 🌐 Open ports 80 and 443 in your VPS for HTTP and HTTPS access (if you haven't opened them, `start.sh` will do it automatically)
5. 🌐 A registered domain for accessing Traefik and VNC services.

## ⚙️ Setup Instructions

1. **📁 Create Project Directory and Clone Repository**

   First, make a directory for this project, then clone this repo into the directory:

   ```bash
   mkdir projectMT5
   cd projectMT5
   sudo git clone -b main --single-branch https://github.com/dharaarpan7/Ubuntu-Docker-KasmVNC-Wine-MT5-intregation-for-Algos-in-x86-64-cpu.git
   ```

2. **🚀 Run Installation Script**

   Enter the cloned directory and run the `start.sh` file. This will install all necessary dependencies (latest updates, Docker, Docker-compose, apache2-utils, etc.) and then restart:

   ```bash
   cd "Ubuntu-Docker-KasmVNC-Wine-MT5 integration for Algos in x86-64 cpu"
   sudo ./start.sh
   ```

3. **🔑 Setup Traefik Hashed Password**

   After restart, enter the 'main' directory, then setup `TRAEFIK_HASHED_PASSWORD` and copy the entire hashed password:

   Example: `$2y$05$MuKA6rYCP0X3mxy9RzBibeuvzop.Pw150KJxvPDCuzXpracKUorGu`

   ```bash
   cd "projectMT5/Ubuntu-Docker-KasmVNC-Wine-MT5 integration for Algos in x86-64 cpu/setup"
   sudo htpasswd -nB admin
   ```

4. **📝 Edit Environment File**

   Edit the `.env` file with necessary details:

   ```bash
   sudo nano .env
   ```

   Configure the following variables:

   ```bash
   # Backend - MT5
   CUSTOM_USER=mtadmin
   PASSWORD=yourpassword
   VNC_DOMAIN=your-vnc-domain.com

   # Traefik
   TRAEFIK_DOMAIN=your-traefik-domain.com
   TRAEFIK_USERNAME=admin
   ACME_EMAIL=youremail@example.com
   TRAEFIK_HASHED_PASSWORD=<paste_your_hashed_password_here>
   ```

5. **🐳 Create Docker Network and Start Services**

   ```bash
   sudo docker network create traefik-public
   sudo docker-compose up -d --build
   ```

   If everything goes right, it will take some time depending on your VPS hardware configuration and internet speed.

   **🌐 Access URLs:**
   - MT5 Dashboard: `your-vnc-domain.com`
   - Traefik Dashboard: `your-traefik-domain.com`

## 🔧 Maintenance

### 🖥️ Monitor Deployment

**Check container status:**
```bash
sudo docker-compose ps
```

**View logs:**
```bash
sudo docker-compose logs -f mt5
```

**Check Traefik logs:**
```bash
sudo docker-compose logs -f traefik
```

### 📦 Container Management

**Stop services:**
```bash
sudo docker-compose down
```

**Restart services:**
```bash
sudo docker-compose restart
```

**Update and rebuild:**
```bash
sudo git pull
sudo docker-compose down
sudo docker-compose up -d --build
```

**View running containers:**
```bash
sudo docker ps
```

### 🛠️ Troubleshooting Commands

**Check container logs:**
```bash
sudo docker-compose logs mt5
```

**Access container shell:**
```bash
sudo docker-compose exec mt5 bash
```

**Check Wine configuration:**
```bash
sudo docker-compose exec mt5 winecfg
```

**Restart specific service:**
```bash
sudo docker-compose restart mt5
```

**Remove existing containers:**
```bash
sudo docker stop traefik metatrader5 2>/dev/null || true
sudo docker rm traefik metatrader5 2>/dev/null || true
```

**Clean up networks and volumes:**
```bash
sudo docker network prune -f
sudo docker volume prune -f
```

**Remove all stopped containers:**
```bash
sudo docker container prune -f
```

**Remove unused images:**
```bash
sudo docker image prune -f
```

**Remove build cache:**
```bash
sudo docker builder prune -f
```

## 💰 Support the Project

If this project helped you, consider supporting the development:

**💳 PayPal:** [arpandhara007@gmail.com](mailto:arpandhara007@gmail.com)

**🇮🇳 UPI ID:** `dharaarpan7-5@okicici`

**₿ Bitcoin (BTC Network):** `1ezef3L2DhWLXYEZGy4MB4GtSbHwGefEN`

**₿ Bitcoin (BEP20):** `0x88a0084cceb3fc5499552d724db4d6232e7ddf7b`

**💵 USDT (BEP20):** `0x88a0084cceb3fc5499552d724db4d6232e7ddf7b`

**💵 USDT (TRC20):** `TBCgFHxXGSyYArqJoBquB1c5si6iZPKpDx`

---

⭐ **Star this repository if it helped you!** ⭐
