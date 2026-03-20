#!/usr/bin/env bash
set -euo pipefail

echo "🧪 Medicine Reminder Agent - Workflow Test"
echo "==========================================="
echo ""

# Load environment variables
if [[ ! -f .env ]]; then
    echo "❌ .env file not found"
    echo "   Run: cp .env.example .env"
    echo "   Then edit .env and set WHATSAPP_PHONE_NUMBER"
    exit 1
fi

set -a
source .env
set +a

# Validate required variables
if [[ -z "${WHATSAPP_PHONE_NUMBER:-}" ]]; then
    echo "❌ WHATSAPP_PHONE_NUMBER not set in .env"
    exit 1
fi

echo "📋 Test Configuration"
echo "--------------------"
echo "Recipient: $WHATSAPP_PHONE_NUMBER"
echo ""

# Construct the message
MESSAGE="💊 MEDICINE ALERT! Take your medicine"

echo "📤 Sending test message..."
echo ""
echo "Message content:"
echo "  $MESSAGE"
echo ""

# This is a simulation - in production, the agent uses the message() tool
# For manual testing, you can trigger the agent directly via OpenClaw CLI
echo "⚠️  This test simulates the workflow."
echo "   To send an actual message, the agent must run in OpenClaw."
echo ""
echo "To test in OpenClaw:"
echo "  1. Ensure OpenClaw gateway is running: openclaw gateway status"
echo "  2. Trigger the agent manually:"
echo "     openclaw agent run medicine-reminder-agent --message 'Send daily medicine reminder'"
echo ""
echo "✅ Workflow test completed"
echo ""
echo "Expected behavior:"
echo "  - Agent receives 'Send daily medicine reminder' message"
echo "  - SOUL.md activates medicine-alert skill"
echo "  - Skill sends WhatsApp message via message() tool"
echo "  - Recipient receives: $MESSAGE"
