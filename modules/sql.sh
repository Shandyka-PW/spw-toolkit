#!/bin/bash

GREEN='\033[1;32m'
CYAN='\033[1;36m'
NC='\033[0m'

echo -e "${CYAN}[+] SQL Injection test di $1...${NC}"

sqlmap -u "$1" --batch --dbs --output-dir=logs/sqlmap

echo -e "${GREEN}[✓] SQL test selesai -> logs/sqlmap/${NC}"