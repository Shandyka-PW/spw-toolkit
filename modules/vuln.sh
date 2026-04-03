#!/bin/bash

GREEN='\033[1;32m'
CYAN='\033[1;36m'
NC='\033[0m'

echo -e "${CYAN}[+] Checking vulnerability...${NC}"

nmap --script vuln $1 -oN logs/vuln.txt

echo -e "${GREEN}[✓] Vuln scan selesai -> logs/vuln.txt${NC}"