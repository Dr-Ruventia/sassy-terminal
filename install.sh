#!/bin/bash
# Sassy Terminal — Universal Installer
# Author: Dr-Ruventia
# https://github.com/Dr-Ruventia/sassy-terminal

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}🐧 Sassy Terminal — Universal Installer${NC}"
echo -e "${YELLOW}🔥 CHAOS INCOMING!${NC}"
echo ""

# Detect OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    OS="unknown"
fi

echo -e "Detected: $OS"

# Install dependencies
case $OS in
    debian|ubuntu)
        sudo apt update && sudo apt install -y fortune-mod cowsay
        ;;
    fedora|rhel|centos)
        sudo dnf install -y fortune-mod cowsay
        ;;
    arch|manjaro)
        sudo pacman -S --noconfirm fortune-mod cowsay
        ;;
    opensuse|suse)
        sudo zypper install -y fortune-mod cowsay
        ;;
    *)
        echo -e "${RED}⚠️ Unknown distro. Please install fortune and cowsay manually.${NC}"
        ;;
esac

# Install Sassy Terminal
sudo mkdir -p /usr/share/sassy-terminal
sudo cp src/sassy.sh /usr/share/sassy-terminal/
sudo chmod +x /usr/share/sassy-terminal/sassy.sh

# Add to .bashrc
if ! grep -q "sassy-terminal" ~/.bashrc 2>/dev/null; then
    echo -e "\n# Sassy Terminal — Dr-Ruventia\nsource /usr/share/sassy-terminal/sassy.sh" >> ~/.bashrc
    echo -e "${GREEN}✅ Added to ~/.bashrc${NC}"
fi

# Add to .zshrc if it exists
if [ -f ~/.zshrc ]; then
    if ! grep -q "sassy-terminal" ~/.zshrc 2>/dev/null; then
        echo -e "\n# Sassy Terminal — Dr-Ruventia\nsource /usr/share/sassy-terminal/sassy.sh" >> ~/.zshrc
        echo -e "${GREEN}✅ Added to ~/.zshrc${NC}"
    fi
fi

# Create config
cat > ~/.sassy-config.conf << 'CONFIG'
# Sassy Terminal Configuration
# Author: Dr-Ruventia
CHAOS_LEVEL=10
QUESTION_CHANCE=50
CONFIG

echo -e "${GREEN}✅ Config created: ~/.sassy-config.conf${NC}"

echo ""
echo -e "${GREEN}🎉 Installation complete!${NC}"
echo -e "${YELLOW}🔥 CHAOS LEVEL: 10/10${NC}"
echo ""
echo -e "Run: ${YELLOW}source ~/.bashrc${NC} (or restart terminal)"
echo -e "Uninstall: ${RED}./uninstall.sh${NC}"
