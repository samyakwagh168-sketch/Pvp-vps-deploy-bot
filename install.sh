
#!/bin/bash

set -e

REPO="https://github.com/samyakwagh168-sketch/Pvp-vps-deploy-bot.git"
DIR="Pvp-vps-deploy-bot"

echo "================================"
echo "       PVP VPS BOT INSTALLER"
echo "================================"

if ! command -v git >/dev/null 2>&1; then
    echo "Installing Git..."
    sudo apt-get update
    sudo apt-get install -y git
fi

if ! command -v node >/dev/null 2>&1; then
    echo "Node.js is required."
    echo "Install Node.js 20 or newer and run installer again."
    exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
    echo "NPM is required."
    exit 1
fi

if [ -d "$DIR" ]; then
    echo "Bot directory already exists."
    cd "$DIR"
else
    git clone "$REPO" "$DIR"
    cd "$DIR"
fi

if [ -f package.json ]; then
    npm install
else
    echo "ERROR: package.json not found!"
    exit 1
fi

echo "================================"
echo "     PVP VPS BOT INSTALLED"
echo "================================"
echo "Run: npm start"
