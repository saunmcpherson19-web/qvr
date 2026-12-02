# 🚀 SniperFast Vercel Deployment Guide

Your project has been pushed to GitHub and is ready to deploy on Vercel!

## Quick Start on Vercel

### Step 1: Go to Vercel Dashboard
1. Visit https://vercel.com
2. Click "Add New..." > "Project"
3. Click "Continue with GitHub"
4. Authorize Vercel to access your GitHub

### Step 2: Import Your Repository
1. Search for and select: `yo8523453465/sniperfast`
2. Click "Import"

### Step 3: Configure Environment Variables
In the "Environment Variables" section, add:

```
PORT = 3000
NODE_ENV = production
TELEGRAM_BOT_TOKEN = 8860834803:AAErExH3BF5is749IBtJYA8FCriu6U4Nvmk (optional)
TELEGRAM_CHAT_IDS = 8698798589 (optional)
```

### Step 4: Deploy
1. Click "Deploy"
2. Wait for deployment to complete (usually 2-5 minutes)
3. Your app will be live at a URL like: `https://sniperfast-xxx.vercel.app`

## After Deployment

### ✅ Verify Your Deployment
1. Visit your Vercel URL
2. Check that the wallet connection modal appears
3. Test the `/api/health` endpoint at `https://your-url/api/health`

### 📝 Custom Domain (Optional)
1. Go to Vercel Dashboard > Your Project > Settings
2. Click "Domains"
3. Add your custom domain
4. Follow DNS configuration instructions

### 🔧 Environment Variables
To update environment variables later:
1. Go to Settings > Environment Variables
2. Add/edit variables
3. Changes take effect on next deployment

### 🔄 Redeploy After Changes
Every push to GitHub's `main` branch automatically deploys to Vercel!

Just commit and push:
```bash
git add .
git commit -m "Your message"
git push origin main
```

## Troubleshooting

### Build Fails
- Check that all dependencies are in `package.json`
- Ensure `serve.cjs` is in the root of the sniperfast directory
- Check Vercel build logs for specific errors

### Environment Variables Not Working
- Verify variable names match exactly (case-sensitive)
- Redeploy after adding variables
- Check that `.env.example` is configured correctly

### Static Files Not Loading
- Ensure `public/` directory exists
- Check that paths in HTML match your file structure
- Verify files are committed to Git

### Wallet Connection Issues
- Check browser console for JavaScript errors
- Verify ethers.js and WalletConnect CDN links are accessible
- Check that API endpoints are correctly configured

## Support Resources

- Vercel Docs: https://vercel.com/docs
- Node.js on Vercel: https://vercel.com/docs/functions/runtimes/node-js
- GitHub: https://github.com/yo8523453465/sniperfast.git

## GitHub Repository
Your code is now hosted at:
https://github.com/yo8523453465/sniperfast.git

Push any changes to automatically trigger Vercel deployments!

---

**Your SniperFast application is now production-ready on Vercel! 🎉**