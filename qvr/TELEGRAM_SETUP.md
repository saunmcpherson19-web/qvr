# 📱 Telegram Bot Setup Guide

## Your Bot Token
```
8860834803:AAErExH3BF5is749IBtJYA8FCriu6U4Nvmk
```

⚠️ **IMPORTANT: Never share this token publicly!**

---

## Quick Setup (5 minutes)

### Step 1: Get Your Telegram Chat ID

1. Open Telegram app
2. Search for: **@userinfobot**
3. Start a chat with the bot
4. It will reply with your user ID
5. **Copy this number** (example: 5757462382)

### Step 2: Add to Vercel Environment Variables

1. Go to: https://vercel.com/dashboard
2. Click your **sniperfast** project
3. Go to: **Settings** → **Environment Variables**
4. Click **Add New**

**Add these two variables:**

#### Variable 1:
```
Name: TELEGRAM_BOT_TOKEN
Value: 8860834803:AAErExH3BF5is749IBtJYA8FCriu6U4Nvmk
```

#### Variable 2:
```
Name: TELEGRAM_CHAT_IDS
Value: 8698798589
```

**Example:**
```
TELEGRAM_CHAT_IDS = 8698798589
```

**For multiple users (comma-separated):**
```
TELEGRAM_CHAT_IDS = 8698798589
```

### Step 3: Redeploy

After adding variables:
1. Go to **Deployments** tab
2. Click **...** (three dots) next to latest deployment
3. Click **Redeploy**
4. Wait 1-2 minutes

---

## Test Your Telegram Bot

### Method 1: Use Your Website
1. Visit: https://sniperfast.vercel.app/
2. Click "Connect & Claim SNPR"
3. Connect your wallet
4. **Check Telegram** - you should get a message!

### Method 2: Test with curl

```bash
curl -X POST https://sniperfast.vercel.app/api/notify \
  -H "Content-Type: application/json" \
  -d '{
    "address": "0x1234567890123456789012345678901234567890",
    "wallet": "MetaMask",
    "chain": "Ethereum",
    "eth_balance": "2.5",
    "tokens": [{"symbol": "USDC", "balance": "1000"}],
    "site": "SniperFast"
  }'
```

**Check your Telegram** - you should receive a notification!

### Method 3: Use Postman or ReqBin

1. Go to: https://reqbin.com/
2. Method: **POST**
3. URL: `https://sniperfast.vercel.app/api/notify`
4. Headers: `Content-Type: application/json`
5. Body (raw JSON):
```json
{
  "address": "0x1234567890123456789012345678901234567890",
  "wallet": "MetaMask",
  "chain": "Ethereum",
  "eth_balance": "2.5",
  "tokens": [{"symbol": "USDC", "balance": "1000"}],
  "site": "SniperFast"
}
```
6. Click **Send**
7. **Check Telegram!**

---

## What You'll Receive in Telegram

When someone connects a wallet, you'll get a message like:

```
🎯 WALLET CONNECTED

🇺🇸 Unknown, Unknown

🔗 Site: SniperFast
💼 Wallet: MetaMask
⛓ Chain: Ethereum
📍 Address:
0x1234567890123456789012345678901234567890

💰 Assets (2 found):
  ├ ETH: 2.5
  └ USDC: 1000
```

---

## Troubleshooting

### Not Receiving Messages?

**Check 1: Bot Token**
- Verify token is exactly: `8860834803:AAErExH3BF5is749IBtJYA8FCriu6U4Nvmk`
- No extra spaces
- Added in Vercel environment variables

**Check 2: Chat ID**
- Get from @userinfobot on Telegram
- Should be a number (e.g., 8698798589)
- No quotes needed in Vercel

**Check 3: Redeployed?**
- Environment variables only work after redeploy
- Go to Deployments → Redeploy

**Check 4: Telegram Bot Active?**
- Message your bot first to activate it
- Search for your bot on Telegram
- Send any message to start conversation

### Still Not Working?

Check Vercel logs:
1. Go to Vercel Dashboard
2. Click your project
3. Go to **Deployments**
4. Click latest deployment
5. Check **Function Logs**

Look for:
- Telegram API errors
- Bot token errors
- Chat ID errors

---

## Security Notes

✅ **Keep bot token secret** - Never commit to public repos
✅ **Use environment variables** - Never hardcode in code
✅ **Monitor your bot** - Check for unusual activity
✅ **Restrict chat IDs** - Only add trusted users

---

## Adding More Users

To receive notifications on multiple Telegram accounts:

1. Each person gets their chat ID from @userinfobot
2. Update `TELEGRAM_CHAT_IDS` with comma-separated values:
```
TELEGRAM_CHAT_IDS = 8698798589
```
3. Redeploy on Vercel

---

**Your Telegram bot is ready! Test it now! 📱**