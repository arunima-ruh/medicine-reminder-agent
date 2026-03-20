# Medicine Reminder Agent

**Daily WhatsApp medicine reminders for your loved ones**

## Overview

This OpenClaw agent sends a daily urgent medicine reminder via WhatsApp at 1:00 PM IST (after lunch). Perfect for caregivers who want to ensure their family members never miss their medication.

## Features

- 💊 **Daily reminders** — Automated message every day at 1 PM IST
- 📱 **WhatsApp delivery** — Direct message to recipient's phone
- ⚡ **Urgent tone** — Clear, attention-grabbing alert message
- 🔧 **OpenClaw-native** — Uses native `message()` tool, no external API keys needed

## Prerequisites

1. **OpenClaw Gateway** installed and running
2. **WhatsApp channel** configured in OpenClaw
3. **Environment variables** set (see Configuration)

## Quick Start

### 1. Install Dependencies

```bash
cd medicine-reminder-agent
./install-dependencies.sh
```

### 2. Configure Environment

```bash
cp .env.example .env
# Edit .env and set:
# - WHATSAPP_PHONE_NUMBER (recipient's phone number with country code)
```

### 3. Validate Setup

```bash
./check-environment.sh
```

### 4. Test the Workflow

```bash
./test-workflow.sh
```

### 5. Deploy Cron Job

```bash
# Copy cron job to OpenClaw
cp cron/daily-medicine-reminder.json ~/.openclaw/cron/

# Restart gateway to load the cron job
openclaw gateway restart
```

## Configuration

### Required Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `WHATSAPP_PHONE_NUMBER` | Recipient's phone number (with country code) | `+919876543210` |

### Schedule

The reminder runs **every day at 1:00 PM IST** (7:30 AM UTC).

- Cron expression: `30 7 * * *`
- Timezone: UTC (adjust if your OpenClaw instance runs in a different timezone)

### Customization

To change the reminder message, edit `skills/medicine-alert/SKILL.md` and modify the message text in the Usage section.

## Files

```
medicine-reminder-agent/
├── README.md                          # This file
├── openclaw.json                      # Agent configuration
├── .env.example                       # Environment template
├── .gitignore
├── check-environment.sh               # Validates environment
├── install-dependencies.sh            # Installs dependencies
├── test-workflow.sh                   # Tests the workflow
├── cron/
│   └── daily-medicine-reminder.json   # Cron job definition
├── workflows/
│   └── main.yaml                      # Lobster workflow (not used in direct cron mode)
├── workspace/
│   ├── SOUL.md                        # Agent persona and orchestration
│   └── IDENTITY.md                    # Agent identity
└── skills/
    └── medicine-alert/
        └── SKILL.md                   # Medicine alert skill
```

## How It Works

1. **OpenClaw cron** triggers the agent at 1:00 PM IST daily
2. **Agent receives** the "Send daily medicine reminder" message
3. **SOUL.md orchestration** activates the `medicine-alert` skill
4. **Skill execution** sends WhatsApp message via native `message()` tool
5. **Recipient receives** urgent medicine reminder on their phone

## Troubleshooting

### Message not sending

1. Check WhatsApp channel is configured:
   ```bash
   openclaw gateway status
   ```

2. Verify phone number format:
   - Must include country code (e.g., `+91` for India)
   - No spaces or special characters except `+`

3. Check logs:
   ```bash
   openclaw gateway logs
   ```

### Cron job not triggering

1. Verify cron job is loaded:
   ```bash
   ls ~/.openclaw/cron/daily-medicine-reminder.json
   ```

2. Check gateway is running:
   ```bash
   openclaw gateway status
   ```

3. Restart gateway:
   ```bash
   openclaw gateway restart
   ```

### Time zone issues

If the reminder arrives at the wrong time:
- Check your OpenClaw instance timezone
- Adjust cron expression in `cron/daily-medicine-reminder.json`
- Use [crontab.guru](https://crontab.guru/) to convert times

## Support

For issues or questions:
- Check OpenClaw documentation: https://docs.openclaw.com
- Review the troubleshooting guide above
- Test manually with `./test-workflow.sh`

## License

MIT License - Free to use and modify
