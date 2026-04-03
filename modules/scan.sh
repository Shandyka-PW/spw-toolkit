#!/bin/bash

GREEN='\033[1;32m'
CYAN='\033[1;36m'
NC='\033[0m'

echo -e "${CYAN}[+] Scanning ports di $1...${NC}"

nmap -sS -sV -T4 $1 -oN logs/scan.txt

echo -e "${GREEN}[✓] Scan selesai -> logs/scan.txt${NC}"