#!/usr/bin/env bash
set -euo pipefail

echo "🔍 Medicine Reminder Agent - Environment Check"
echo "=============================================="
echo ""

# Track validation status
all_valid=true

# Check if .env exists
if [[ ! -f .env ]]; then
    echo "❌ .env file not found"
    echo "   Run: cp .env.example .env"
    echo "   Then edit .env and set WHATSAPP_PHONE_NUMBER"
    all_valid=false
else
    echo "✅ .env file exists"
fi

# Load environment variables if .env exists
if [[ -f .env ]]; then
    set -a
    source .env
    set +a
fi

echo ""
echo "📋 Required Environment Variables"
echo "---------------------------------"

# Check WHATSAPP_PHONE_NUMBER
if [[ -z "${WHATSAPP_PHONE_NUMBER:-}" ]]; then
    echo "❌ WHATSAPP_PHONE_NUMBER not set"
    all_valid=false
else
    # Validate phone number format (must start with +)
    if [[ "$WHATSAPP_PHONE_NUMBER" =~ ^\+[0-9]{10,15}$ ]]; then
        echo "✅ WHATSAPP_PHONE_NUMBER: $WHATSAPP_PHONE_NUMBER"
    else
        echo "⚠️  WHATSAPP_PHONE_NUMBER: $WHATSAPP_PHONE_NUMBER"
        echo "   Warning: Phone number should start with + and include country code"
        echo "   Example: +919876543210 (India), +11234567890 (US)"
    fi
fi

echo ""
echo "🔧 Required Binaries"
echo "-------------------"

# Check for curl
if command -v curl &> /dev/null; then
    echo "✅ curl: $(curl --version | head -n1)"
else
    echo "❌ curl not found"
    echo "   Install: apt-get install curl (Debian/Ubuntu)"
    all_valid=false
fi

# Check for jq
if command -v jq &> /dev/null; then
    echo "✅ jq: $(jq --version)"
else
    echo "❌ jq not found"
    echo "   Install: apt-get install jq (Debian/Ubuntu)"
    all_valid=false
fi

echo ""
echo "🌐 OpenClaw Connectivity"
echo "-----------------------"

# Check if OpenClaw gateway is running
if command -v openclaw &> /dev/null; then
    echo "✅ openclaw CLI found"
    
    # Try to get gateway status
    if openclaw gateway status &> /dev/null; then
        echo "✅ OpenClaw gateway is running"
    else
        echo "⚠️  OpenClaw gateway not running"
        echo "   Start with: openclaw gateway start"
    fi
else
    echo "⚠️  openclaw CLI not found"
    echo "   This agent requires OpenClaw to be installed"
fi

echo ""
echo "📱 WhatsApp Channel"
echo "------------------"
echo "⚠️  Cannot auto-verify WhatsApp channel configuration"
echo "   Please ensure WhatsApp is configured in OpenClaw:"
echo "   1. Check OpenClaw dashboard for channel setup"
echo "   2. Test manually with: ./test-workflow.sh"

echo ""
echo "=============================================="
if [[ "$all_valid" == true ]]; then
    echo "✅ All checks passed!"
    echo ""
    echo "Next steps:"
    echo "  1. Run: ./test-workflow.sh"
    echo "  2. Deploy cron: cp cron/daily-medicine-reminder.json ~/.openclaw/cron/"
    echo "  3. Restart gateway: openclaw gateway restart"
    exit 0
else
    echo "❌ Some checks failed"
    echo ""
    echo "Fix the issues above and run this script again."
    exit 1
fi
