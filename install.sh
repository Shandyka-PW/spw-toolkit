
#!/bin/bash

# ===== WARNA =====
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
CYAN='\033[1;36m'
NC='\033[0m'

clear

echo -e "${CYAN}╔══════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${GREEN}      SPW TOOLKIT INSTALLER          ${CYAN}║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════╝${NC}"
echo ""

# ===== DETEKSI OS =====
echo -e "${YELLOW}[~] Checking OS...${NC}"

if [[ -f /etc/debian_version ]]; then
    OS="debian"
elif [[ -f /etc/arch-release ]]; then
    OS="arch"
elif [[ -f /etc/redhat-release ]]; then
    OS="redhat"
else
    OS="unknown"
fi

echo -e "${GREEN}[✓] OS detected: $OS${NC}"
echo ""

# ===== INSTALL DEPENDENCY =====
echo -e "${YELLOW}[~] Installing dependencies...${NC}"

if [[ $OS == "debian" ]]; then
    sudo apt update
    sudo apt install -y nmap sqlmap figlet lolcat
elif [[ $OS == "arch" ]]; then
    sudo pacman -Sy nmap sqlmap figlet lolcat --noconfirm
elif [[ $OS == "redhat" ]]; then
    sudo yum install -y nmap sqlmap figlet
else
    echo -e "${RED}[!] OS tidak dikenali, install manual ya${NC}"
fi

echo -e "${GREEN}[✓] Dependencies installed${NC}"
echo ""

# ===== SET PERMISSION =====
echo -e "${YELLOW}[~] Setting permission...${NC}"

chmod +x spw.sh
chmod +x modules/*.sh

echo -e "${GREEN}[✓] Permission ready${NC}"
echo ""

# ===== BUAT FOLDER =====
echo -e "${YELLOW}[~] Preparing directories...${NC}"

mkdir -p logs

echo -e "${GREEN}[✓] Folder logs siap${NC}"
echo ""

# ===== SELESAI =====
echo -e "${CYAN}══════════════════════════════════════${NC}"
echo -e "${GREEN}[✓] INSTALLATION COMPLETE!${NC}"
echo -e "${CYAN}══════════════════════════════════════${NC}"

echo ""
echo -e "${YELLOW}Cara menjalankan:${NC}"
echo -e "${GREEN}./spw.sh${NC}"
echo ""