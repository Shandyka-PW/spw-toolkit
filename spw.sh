```bash
#!/bin/bash

# ===== WARNA (AMAN) =====
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
NC='\033[0m'

clear

# ===== BANNER =====
echo -e "${CYAN}╔══════════════════════════════════════╗${NC}"
echo -e "${CYAN}║${GREEN}      SPW TOOLKIT v1.0               ${CYAN}║${NC}"
echo -e "${CYAN}║${YELLOW}      Cyber Security Toolkit         ${CYAN}║${NC}"
echo -e "${CYAN}║${WHITE}      by Shandyka PW                 ${CYAN}║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════╝${NC}"

echo ""

# ===== FITUR =====
echo -e "${YELLOW}╭─[ FITUR TOOL ]${NC}"
echo -e "${CYAN}│ • Recon (scan target)"
echo -e "│ • Port scanning"
echo -e "│ • Service detection"
echo -e "│ • Basic vuln scan"
echo -e "│ • SQL test (opsional)"
echo -e "│ • Logging hasil${NC}"
echo -e "${YELLOW}╰────────────────────────────${NC}"

echo ""

# ===== TOOLS =====
echo -e "${YELLOW}╭─[ TOOLS DIGUNAKAN ]${NC}"
echo -e "${BLUE}│ • Nmap"
echo -e "│ • sqlmap"
echo -e "│ • Wireshark${NC}"
echo -e "${YELLOW}╰────────────────────────────${NC}"

echo ""

# ===== MENU =====
echo -e "${GREEN}[1] Recon Target${NC}"
echo -e "${GREEN}[2] Scan Ports${NC}"
echo -e "${GREEN}[3] Vulnerability Scan${NC}"
echo -e "${GREEN}[4] SQL Injection Test${NC}"
echo -e "${GREEN}[5] Full Auto Scan${NC}"
echo -e "${RED}[0] Exit${NC}"

echo ""

# ===== INPUT (FIX BUG WARNA) =====
printf "${CYAN}[?] Pilih menu: ${NC}"
read menu

printf "${CYAN}[?] Masukkan target (IP/URL): ${NC}"
read target

echo ""

# ===== LOADING =====
echo -e "${YELLOW}[~] Menjalankan...${NC}"
sleep 1

# ===== EKSEKUSI =====
case $menu in
  1) bash modules/recon.sh "$target" ;;
  2) bash modules/scan.sh "$target" ;;
  3) bash modules/vuln.sh "$target" ;;
  4) bash modules/sql.sh "$target" ;;
  5)
     bash modules/recon.sh "$target"
     bash modules/scan.sh "$target"
     bash modules/vuln.sh "$target"
     ;;
  0) exit ;;
  *) echo -e "${RED}[!] Pilihan salah!${NC}" ;;
esac