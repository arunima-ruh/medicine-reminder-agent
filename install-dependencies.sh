#!/usr/bin/env bash
set -euo pipefail

echo "📦 Medicine Reminder Agent - Dependency Installation"
echo "===================================================="
echo ""

# Detect OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if command -v apt-get &> /dev/null; then
        echo "🐧 Detected: Debian/Ubuntu Linux"
        echo ""
        
        echo "Installing required packages..."
        sudo apt-get update -qq
        sudo apt-get install -y curl jq
        
    elif command -v yum &> /dev/null; then
        echo "🐧 Detected: RedHat/CentOS Linux"
        echo ""
        
        echo "Installing required packages..."
        sudo yum install -y curl jq
        
    else
        echo "⚠️  Unsupported Linux distribution"
        echo "   Please install manually: curl, jq"
        exit 1
    fi
    
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "🍎 Detected: macOS"
    echo ""
    
    if ! command -v brew &> /dev/null; then
        echo "❌ Homebrew not found"
        echo "   Install from: https://brew.sh"
        exit 1
    fi
    
    echo "Installing required packages..."
    brew install curl jq
    
else
    echo "⚠️  Unsupported operating system: $OSTYPE"
    echo "   Please install manually: curl, jq"
    exit 1
fi

echo ""
echo "✅ Dependencies installed successfully!"
echo ""
echo "Next steps:"
echo "  1. Configure environment: cp .env.example .env && nano .env"
echo "  2. Validate setup: ./check-environment.sh"
echo "  3. Test workflow: ./test-workflow.sh"
