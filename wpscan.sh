#!/data/data/com.termux/files/usr/bin/bash

# Color codes for better output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[+] Updating Termux packages...${NC}"
pkg update -y && pkg upgrade -y

echo -e "${BLUE}[+] Installing essential dependencies...${NC}"
pkg install -y ruby clang make git libcurl libxml2 libxslt openssl curl wget unzip

echo -e "${BLUE}[+] Installing bundler for better gem management...${NC}"
gem install bundler

echo -e "${BLUE}[+] Installing WPScan (latest version)...${NC}"
gem install wpscan --no-document

echo -e "${BLUE}[+] Updating WPScan database...${NC}"
wpscan --update

echo -e "${GREEN}[✓] WPScan installation completed successfully!${NC}"
echo -e "${YELLOW}Usage examples:${NC}"
echo -e "  ${GREEN}wpscan --url https://example.com${NC}"
echo -e "  ${GREEN}wpscan --url https://example.com -e vp${NC} # Vulnerable plugins"
echo -e "  ${GREEN}wpscan --url https://example.com --api-token YOUR_TOKEN${NC}"
echo -e ""
echo -e "${BLUE}[+] Get free API token: https://wpscan.com/api${NC}"
echo -e "${GREEN}[✓] Ready to scan!${NC}"
