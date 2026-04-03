#!/bin/bash

GREEN='\033[1;32m'
CYAN='\033[1;36m'
NC='\033[0m'

echo -e "${CYAN}[+] Recon target: $1${NC}"
mkdir -p logs

nmap -sn $1 -oN logs/recon.txt

echo -e "${GREEN}[✓] Recon selesai -> logs/recon.txt${NC}"