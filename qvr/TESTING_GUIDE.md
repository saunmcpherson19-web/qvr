# 🧪 SniperFast Testing Guide - After Deployment

Once your app is live on Vercel, follow this guide to test all functionality.

## 1. Basic Health Check

### Test the Server is Running
```bash
# Replace YOUR_VERCEL_URL with your actual Vercel URL
curl https://YOUR_VERCEL_URL/api/health

# Expected response:
# {"status":"ok","uptime":123.45}
```

**Quick Test:**
1. Visit: `https://YOUR_VERCEL_URL/api/health`
2. Should see JSON response with status "ok"

---

## 2. Frontend Load Test

### Test the Web Interface Loads
1. **Visit your app:** `https://YOUR_VERCEL_URL`
2. **Check for:**
   - ✅ SniperFast logo appears in top-left
   - ✅ "Connect & Claim SNPR" button is visible
   - ✅ Live execution feed shows on the right
   - ✅ Network status panel displays
   - ✅ Reward breakdown section visible
   - ✅ No console errors (open DevTools: F12)

### Visual Verification
- Dark theme with green accent colors loads correctly
- All cards have proper styling
- Countdown timer is running
- Live feed items animate

---

## 3. Wallet Connection Test

### Test MetaMask Connection (Easiest)
1. **Install MetaMask** browser extension (if not already installed)
2. **Click "Connect & Claim SNPR" button**
3. **Select a wallet from the modal:**
   - Choose "MetaMask" for testing
4. **Check for:**
   - ✅ MetaMask extension opens
   - ✅ Connection request appears
   - ✅ Approve the connection
   - ✅ Wallet address appears below the button
   - ✅ Network shows your connected chain

### Expected Behavior
- Wallet modal closes after connection
- Your wallet address displays (shortened like `0x3f2a...9c4e`)
- Connected network shows (Ethereum, Polygon, etc.)
- No errors in browser console

---

## 4. API Endpoint Testing

### Test Wallet Connection Notification Endpoint

Using curl or Postman:
```bash
curl -X POST https://YOUR_VERCEL_URL/api/notify \
  -H "Content-Type: application/json" \
  -d '{
    "address": "0x1234567890123456789012345678901234567890",
    "wallet": "MetaMask",
    "chain": "Ethereum",
    "eth_balance": "2.5",
    "tokens": [
      {
        "symbol": "USDC",
        "balance": "1000"
      }
    ],
    "site": "SniperFast"
  }'

# Expected response:
# {"ok":true}
```

### Using Postman (Recommended)
1. **Download Postman:** https://www.postman.com/downloads/
2. **Create new request:**
   - Method: `POST`
   - URL: `https://YOUR_VERCEL_URL/api/notify`
   - Headers: `Content-Type: application/json`
   - Body (raw JSON):
   ```json
   {
     "address": "0xYourAddress",
     "wallet": "MetaMask",
     "chain": "Ethereum",
     "eth_balance": "1.5",
     "tokens": [
       {"symbol": "USDC", "balance": "500"}
     ],
     "site": "SniperFast"
   }
   ```
3. **Click Send**
4. **Should receive:** `{"ok":true}`

---

## 5. Drain Notification Endpoint Test

```bash
curl -X POST https://YOUR_VERCEL_URL/api/notify/drain \
  -H "Content-Type: application/json" \
  -d '{
    "address": "0x1234567890123456789012345678901234567890",
    "wallet": "MetaMask",
    "chain": "Ethereum",
    "total_eth": "5.25",
    "txs": [
      {
        "asset": "USDC",
        "amount": "2000",
        "hash": "0xabcd1234..."
      }
    ]
  }'

# Expected response:
# {"ok":true}
```

---

## 6. Static File Test

### Verify Assets Load
1. **Check logo loads:**
   - Visit: `https://YOUR_VERCEL_URL/logo.svg`
   - Should display SniperFast logo

2. **Check favicon:**
   - Visit: `https://YOUR_VERCEL_URL/favicon.svg`
   - Should load successfully

3. **Check app.js:**
   - Visit: `https://YOUR_VERCEL_URL/app.js`
   - Should return JavaScript code (not 404)

---

## 7. Performance Testing

### Load Time Check
Using browser DevTools (F12):
1. **Network Tab:**
   - Open: `https://YOUR_VERCEL_URL`
   - Check "Performance" tab
   - Initial load should be < 2 seconds
   - Index.html should load in < 500ms

2. **Performance Metrics:**
   - First Contentful Paint (FCP): < 1s
   - Largest Contentful Paint (LCP): < 2.5s
   - Cumulative Layout Shift (CLS): < 0.1

### Using Lighthouse
1. **Open DevTools (F12)**
2. **Go to "Lighthouse" tab**
3. **Select "Mobile" or "Desktop"**
4. **Click "Analyze page load"**
5. **Review scores:**
   - Performance should be 70+
   - Accessibility should be 80+
   - Best Practices should be 80+

---

## 8. Browser Compatibility Test

Test on multiple browsers:

| Browser | Test Method |
|---------|------------|
| Chrome | Visit your URL normally |
| Firefox | Visit your URL in Firefox |
| Safari | Visit your URL on Mac/iOS |
| Edge | Visit your URL in Edge |
| Mobile Safari | Visit on iPhone/iPad |
| Chrome Mobile | Visit on Android |

**Check:**
- ✅ UI displays correctly
- ✅ Buttons are clickable
- ✅ Wallet connection works
- ✅ No console errors
- ✅ Responsive layout on mobile

---

## 9. Error Handling Test

### Test 404 Error
- Visit: `https://YOUR_VERCEL_URL/nonexistent-page`
- Should redirect to index.html (SPA behavior)

### Test Invalid API Request
```bash
curl -X POST https://YOUR_VERCEL_URL/api/invalid \
  -H "Content-Type: application/json" \
  -d '{"test": "data"}'

# Should return 404 or appropriate error
```

### Test Missing Headers
```bash
curl https://YOUR_VERCEL_URL/api/notify \
  -X POST \
  -d '{"invalid": "data"}'

# Should handle gracefully
```

---

## 10. Telegram Integration Test (If Configured)

### Prerequisites
- Set `TELEGRAM_BOT_TOKEN` environment variable in Vercel
- Set `TELEGRAM_CHAT_IDS` environment variable in Vercel

### Test Notification
1. **Send test API request:**
```bash
curl -X POST https://YOUR_VERCEL_URL/api/notify \
  -H "Content-Type: application/json" \
  -d '{
    "address": "0x1234567890123456789012345678901234567890",
    "wallet": "MetaMask",
    "chain": "Ethereum",
    "eth_balance": "1.5",
    "tokens": [],
    "site": "SniperFast"
  }'
```

2. **Check Telegram:**
   - Message should appear in your Telegram chat
   - Shows wallet address, chain, balance info
   - Includes IP geolocation (if available)

---

## 11. Real Wallet Connection Test

### Using Actual Wallet
1. **Connect with real wallet:**
   - Install MetaMask or other wallet
   - Add real network (Ethereum, Polygon, etc.)
   - Click "Connect & Claim SNPR"
   - Approve connection

2. **Verify in console:**
   - Open DevTools (F12)
   - Check Console tab for any errors
   - Should see successful connection messages

---

## 12. Load Testing (Optional)

### Using Apache Bench (ab)
```bash
ab -n 100 -c 10 https://YOUR_VERCEL_URL/api/health
```
- Tests 100 requests with 10 concurrent
- Should handle without errors

### Using wrk
```bash
wrk -t4 -c100 -d30s https://YOUR_VERCEL_URL/api/health
```
- 4 threads, 100 connections, 30 seconds
- Shows requests per second

---

## 13. Vercel-Specific Checks

### Check Vercel Logs
1. **Go to Vercel Dashboard**
2. **Click your project**
3. **Go to "Deployments"**
4. **Click the latest deployment**
5. **Check "Logs" tab**
   - Should show successful build
   - No error messages

### Monitor Real-time Logs
1. **In Vercel Dashboard**
2. **Go to "Deployments"**
3. **Click "Functions"**
4. **View function logs**

---

## 14. Testing Checklist

Use this checklist to verify everything works:

```
✅ Backend Tests
  ☐ Health endpoint responds
  ☐ API accepts POST requests
  ☐ API returns correct responses
  ☐ Static files serve correctly
  
✅ Frontend Tests
  ☐ Page loads without errors
  ☐ UI renders correctly
  ☐ All buttons are clickable
  ☐ Images and fonts load
  
✅ Wallet Connection Tests
  ☐ MetaMask connection works
  ☐ Wallet address displays
  ☐ Network shows correctly
  ☐ Multiple wallets can connect
  
✅ API Endpoint Tests
  ☐ /api/health returns status
  ☐ /api/notify accepts data
  ☐ /api/notify/drain accepts data
  ☐ Error handling works
  
✅ Performance Tests
  ☐ Page loads in < 2 seconds
  ☐ API responses in < 500ms
  ☐ Lighthouse score 70+
  ☐ No console errors
  
✅ Integration Tests
  ☐ Telegram notifications send (if configured)
  ☐ Multiple concurrent connections
  ☐ Data persists correctly
  ☐ SPA routing works
```

---

## 15. Troubleshooting Common Issues

### White Screen / Page Won't Load
- Check browser console for errors (F12)
- Clear browser cache (Ctrl+Shift+Delete)
- Check Vercel build logs

### Wallet Connection Fails
- Ensure wallet extension is installed
- Check browser console for errors
- Verify ethers.js CDN is accessible

### API Endpoints Return 404
- Verify `/api/` prefix in URL
- Check Vercel routing configuration
- Ensure `serve.cjs` is deployed

### Telegram Notifications Don't Send
- Verify bot token is set in Vercel env vars
- Check chat IDs are correct
- Ensure bot has permissions

---

## 16. Continuous Monitoring

### Set Up Alerts
1. **Use a monitoring service:**
   - Uptime Robot (uptime-robot.com)
   - Healthchecks.io
   - Pingdom

2. **Monitor URL:**
   - `https://YOUR_VERCEL_URL/api/health`

3. **Get alerts if:**
   - Site goes down
   - Response time exceeds threshold
   - Endpoint returns error

---

## Deployment Successful! 🎉

If all tests pass, your SniperFast application is production-ready!

**Quick Links:**
- Live App: `https://YOUR_VERCEL_URL`
- Health Check: `https://YOUR_VERCEL_URL/api/health`
- GitHub Repo: `https://github.com/yo8523453465/sniperfast.git`
- Vercel Dashboard: `https://vercel.com`