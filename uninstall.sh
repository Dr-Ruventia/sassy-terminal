#!/bin/bash
# Sassy Terminal — Uninstaller
# Author: Dr-Ruventia

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${RED}🗑️ Uninstalling Sassy Terminal...${NC}"

sudo rm -rf /usr/share/sassy-terminal
sed -i '/sassy-terminal/d' ~/.bashrc
[ -f ~/.zshrc ] && sed -i '/sassy-terminal/d' ~/.zshrc
rm -f ~/.sassy-config.conf

echo -e "${GREEN}✅ Sassy Terminal removed!${NC}"
echo -e "${GREEN}🚀 Your terminal is peaceful again.${NC}"
