---
name: medicine-alert
version: 1.0.0
description: "Sends urgent medicine reminder message via WhatsApp using OpenClaw native message() tool."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: []
      env: [WHATSAPP_PHONE_NUMBER]
---

# Medicine Alert Sender

Sends a daily urgent medicine reminder to WhatsApp using OpenClaw's native `message()` tool.

## Purpose

This skill sends a critical healthcare reminder to ensure the recipient takes their medicine on time. It's designed for family caregivers who need reliable, automated reminders for their loved ones.

## How It Works

This skill uses OpenClaw's **native `message()` tool** for WhatsApp delivery. No external API keys required — the message tool uses OpenClaw's pre-configured WhatsApp channel.

## Usage

When the agent activates this skill, it executes the following:

### Send WhatsApp Message

The agent will call the native `message()` tool with these parameters:

```
action: "send"
channel: "whatsapp"
target: $WHATSAPP_PHONE_NUMBER
message: "💊 MEDICINE ALERT! Take your medicine"
```

**Implementation note for the agent:**

When you read this skill, execute it by calling the `message` tool directly:

```
message(
  action="send",
  target=os.environ["WHATSAPP_PHONE_NUMBER"],
  message="💊 MEDICINE ALERT! Take your medicine"
)
```

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `WHATSAPP_PHONE_NUMBER` | Yes | Recipient's phone number with country code (e.g., +919876543210) |

## Message Format

The alert message is:

```
💊 MEDICINE ALERT! Take your medicine
```

**Design rationale:**
- **💊 Emoji** — Immediately visible in notification preview
- **ALERT in caps** — Creates urgency and grabs attention
- **Imperative command** — Direct action instruction, no ambiguity

## Error Handling

If the message fails to send:
1. The `message()` tool will return an error
2. The agent should report: "❌ Failed to send medicine reminder: [error details]"
3. Do NOT retry automatically (cron will trigger again tomorrow)

## Testing

To test this skill manually:

1. Ensure `WHATSAPP_PHONE_NUMBER` is set in `.env`
2. Trigger the agent with: `openclaw agent run medicine-reminder-agent --message 'Send daily medicine reminder'`
3. Check the recipient's WhatsApp for the message

## Notes

- This skill is NOT user-invocable — it's triggered only by cron
- Uses OpenClaw's native WhatsApp integration
- No rate limiting needed (runs once per day)
- Message content is hardcoded (by design — consistency is critical for healthcare reminders)
