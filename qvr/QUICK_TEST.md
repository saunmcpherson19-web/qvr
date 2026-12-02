# ⚡ Quick Testing - After Vercel Deployment

Once your app is live on Vercel, use this **5-minute quick test** to verify everything works.

## Step 1: Get Your Vercel URL
After deployment completes, you'll see something like:
```
https://sniperfast-abc123.vercel.app
```
Save this URL - you'll use it for all tests.

---

## Step 2: Automated Testing (Easiest)

### For Windows Users:
```powershell
# Copy and run in PowerShell
.\test-deployment.ps1 -VercelUrl "https://your-app.vercel.app"
```

### For Mac/Linux Users:
```bash
# Copy and run in terminal
chmod +x test-deployment.sh
./test-deployment.sh https://your-app.vercel.app
```

This runs all tests automatically! ✅

---

## Step 3: Manual Quick Tests (If scripts don't work)

### Test 1: Website Loads (30 seconds)
```
1. Visit: https://your-app.vercel.app
2. Look for:
   ✅ SniperFast logo
   ✅ "Connect & Claim SNPR" button
   ✅ Green accent colors
   ✅ Live feed on right side
```

### Test 2: Server is Running (30 seconds)
```
1. Visit: https://your-app.vercel.app/api/health
2. Should see JSON like: {"status":"ok","uptime":123}
   ✅ If you see this, your server works!
```

### Test 3: Wallet Connection (1 minute)
```
1. On your website, click "Connect & Claim SNPR"
2. Select "MetaMask" from the wallet list
3. MetaMask popup should open
4. Click "Connect"
5. Your wallet address should appear below the button
   ✅ If this works, frontend works!
```

### Test 4: API Endpoint Works (1 minute)
Use online curl tool: https://reqbin.com/

```
1. Go to reqbin.com
2. Select POST method
3. Enter URL: https://your-app.vercel.app/api/notify
4. Click Headers tab, add: Content-Type: application/json
5. In Body tab (raw), paste:
   {
     "address": "0x1234567890123456789012345678901234567890",
     "wallet": "MetaMask",
     "chain": "Ethereum",
     "eth_balance": "2.5",
     "tokens": [{"symbol": "USDC", "balance": "1000"}],
     "site": "SniperFast"
   }
6. Click Send
7. Response should be: {"ok":true}
   ✅ If you see this, API works!
```

### Test 5: Check No Errors (1 minute)
```
1. Open your website
2. Press F12 (open DevTools)
3. Go to Console tab
4. Look for red error messages
   ✅ If no red errors, you're good!
```

---

## Step 4: Verify in Vercel Dashboard

### Check Build Status
```
1. Go to: https://vercel.com
2. Find your project: sniperfast
3. Click on it
4. Look for green checkmark ✓ next to latest deployment
   ✅ If it's green, deployment succeeded!
```

### Check Server Logs
```
1. In Vercel dashboard
2. Go to "Deployments"
3. Click your deployment
4. Go to "Logs" tab
5. Look for "Server listening" message
   ✅ If you see this, server started correctly!
```

---

## Complete Verification Checklist

Copy and paste into a document to track:

```
QUICK VERIFICATION CHECKLIST
=============================

Website & Frontend:
☐ Website loads without errors
☐ SniperFast logo visible
☐ "Connect & Claim SNPR" button visible
☐ Live feed panel shows on right
☐ Network status shows
☐ Reward breakdown shows

API Endpoints:
☐ /api/health returns {"status":"ok",...}
☐ /api/notify POST returns {"ok":true}
☐ /api/notify/drain POST returns {"ok":true}

Wallet Connection:
☐ Click "Connect & Claim SNPR" opens modal
☐ Can select MetaMask
☐ MetaMask popup appears
☐ After approval, wallet address shows
☐ Network displays correctly

Performance:
☐ Website loads in < 2 seconds
☐ API responds in < 500ms
☐ No console errors (F12)

Vercel:
☐ Deployment shows green checkmark
☐ Logs show "Server listening"
☐ No build errors

STATUS: [PASS / FAIL]
```

---

## Troubleshooting

### Website Shows Blank / 404
- **Solution:** Wait 2-3 minutes for Vercel deployment to complete
- **Check:** Vercel dashboard shows green checkmark

### "Cannot connect to the internet"
- **Solution:** Check your internet connection
- **Check:** Can you visit other websites?

### Wallet connection doesn't work
- **Solution:** Install MetaMask extension first
- **Check:** MetaMask icon appears in top-right of browser

### API returns error
- **Solution:** Check request format matches exactly
- **Check:** Headers include `Content-Type: application/json`

### Performance is slow
- **Solution:** Normal after first deployment (may warm up)
- **Retry:** Wait 30 seconds and try again

---

## Getting Your Vercel URL

After deployment on Vercel, it will show:

```
Visit: https://sniperfast-[random].vercel.app
```

This is your URL for all tests! Bookmark it! 📍

---

## All Tests Pass? 🎉

Congratulations! Your SniperFast application is **live and working**!

### Next Steps:
1. **Share your URL** with users
2. **Set up custom domain** (optional)
3. **Configure Telegram bot** (optional) 
4. **Monitor logs** regularly
5. **Plan improvements** based on usage

---

## Need Help?

### If tests fail:
1. Check Vercel dashboard logs
2. Look at browser console (F12)
3. Try running tests again
4. Wait for full deployment (5-10 min)

### Performance is everything:
- Keep monitoring response times
- Use Vercel analytics
- Plan scaling if needed

---

## Support Resources

- **Vercel Docs:** https://vercel.com/docs
- **GitHub:** https://github.com/yo8523453465/sniperfast.git
- **Test tools:** https://reqbin.com, https://curl.se

**Your app is now LIVE! 🚀**