#!/bin/bash

echo "🔧 Installing VS Code Extensions for Pattaya Hotel Booking Project"
echo "=================================================================="

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check if VS Code CLI is available
if ! command -v code &> /dev/null; then
    echo -e "${YELLOW}⚠️  VS Code CLI not found!${NC}"
    echo "Please install VS Code first: https://code.visualstudio.com/"
    echo ""
    echo "After installation, you may need to:"
    echo "  - Windows: Restart terminal"
    echo "  - Mac: Install 'code' command from Command Palette"
    echo "  - Linux: Should work automatically"
    exit 1
fi

echo -e "${BLUE}Installing essential extensions...${NC}\n"

# Essential Extensions
extensions=(
    # Docker
    "ms-azuretools.vscode-docker"
    
    # Git
    "eamodio.gitlens"
    "mhutchie.git-graph"
    
    # JavaScript/Node.js
    "dbaeumer.vscode-eslint"
    "esbenp.prettier-vscode"
    "christian-kohler.npm-intellisense"
    "christian-kohler.path-intellisense"
    
    # Database
    "cweijan.vscode-mysql-client2"
    "mtxr.sqltools"
    "mtxr.sqltools-driver-mysql"
    
    # Markdown
    "yzhang.markdown-all-in-one"
    "shd101wyy.markdown-preview-enhanced"
    
    # Remote Development
    "ms-vscode-remote.remote-containers"
    
    # Productivity
    "formulahendry.auto-rename-tag"
    "oderwat.indent-rainbow"
    "ritwickdey.LiveServer"
    
    # Jenkins/Groovy
    "nikolovegor.vscode-groovy"
)

# Install each extension
installed=0
skipped=0

for extension in "${extensions[@]}"; do
    echo -n "Installing $extension... "
    
    # Check if already installed
    if code --list-extensions | grep -qi "^$extension$"; then
        echo -e "${YELLOW}Already installed${NC}"
        ((skipped++))
    else
        # Install extension
        if code --install-extension "$extension" --force > /dev/null 2>&1; then
            echo -e "${GREEN}✓ Installed${NC}"
            ((installed++))
        else
            echo -e "${RED}✗ Failed${NC}"
        fi
    fi
done

echo ""
echo -e "${GREEN}=================================================================="
echo "Installation Complete!"
echo "==================================================================${NC}"
echo ""
echo "📊 Summary:"
echo "  - Installed: $installed extensions"
echo "  - Already installed: $skipped extensions"
echo "  - Total: ${#extensions[@]} extensions"
echo ""
echo "🎯 Next steps:"
echo "  1. Restart VS Code"
echo "  2. Open project: code ."
echo "  3. Configure extensions as needed"
echo ""
echo "💡 Tip: Use Ctrl+Shift+P (Cmd+Shift+P on Mac) to access commands"
echo ""
