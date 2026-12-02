# SniperFast Deployment Guide

## Overview
SniperFast is a full-stack web application with:
- Frontend: React/Vite application served from `index.html` and `public/`
- Backend: Express.js server in `serve.cjs` with API endpoints
- Features: Wallet connection, notifications, Telegram integration

## Prerequisites
- Node.js 18+ and npm/pnpm
- Telegram Bot Token (optional, for notifications)
- Hosting account (Vercel, Render, Railway, etc.)

## Deployment Options

### Option 1: Vercel (Recommended for Frontend + Serverless Functions)
1. Install Vercel CLI: `npm i -g vercel`
2. Login: `vercel login`
3. Deploy: `vercel`
4. Set environment variables in Vercel dashboard:
   - `PORT` (auto-set by Vercel)
   - `TELEGRAM_BOT_TOKEN` (optional)
   - `TELEGRAM_CHAT_IDS` (optional, comma-separated)

### Option 2: Render (Full-stack with persistent server)
1. Create a new Web Service on Render
2. Connect your GitHub repository
3. Configure:
   - Build Command: `npm install && npm run build` (if needed)
   - Start Command: `node serve.cjs`
   - Environment: Node 18
4. Set environment variables in Render dashboard

### Option 3: Railway (Easy full-stack deployment)
1. Install Railway CLI: `npm i -g @railway/cli`
2. Login: `railway login`
3. Initialize: `railway init`
4. Deploy: `railway up`
5. Set environment variables in Railway dashboard

### Option 4: Traditional Hosting (VPS/Docker)
See `Dockerfile` and `docker-compose.yml` for containerized deployment.

## Environment Variables

Create a `.env` file in the root directory:

```env
PORT=3000
TELEGRAM_BOT_TOKEN=8860834803:AAErExH3BF5is749IBtJYA8FCriu6U4Nvmk
TELEGRAM_CHAT_IDS=8698798589
NODE_ENV=production
```

## Local Development

1. Install dependencies: `pnpm install`
2. Set up environment variables in `.env`
3. Run development server: `pnpm run dev`
4. Run production server: `node serve.cjs`

## Build for Production

If you need to rebuild the frontend:
```bash
pnpm run build
# This will create optimized production assets
```

## Health Check
The application includes a health endpoint:
- `GET /api/health` - Returns server status

## API Endpoints
- `POST /api/notify` - Wallet connection notifications
- `POST /api/notify/drain` - Drain operation notifications
- `GET /api/health` - Health check

## Monitoring
- Check server logs for errors
- Monitor Telegram notifications (if configured)
- Use the health endpoint for uptime monitoring

## Troubleshooting

### Common Issues
1. **Port already in use**: Change `PORT` environment variable
2. **Telegram not working**: Verify bot token and chat IDs
3. **Wallet connection issues**: Check console for JavaScript errors
4. **Static files not serving**: Ensure `public/` directory exists

### Logs
- Application logs to console
- Telegram notifications logged when sent
- API requests logged with timing

## Security Notes
- Keep Telegram tokens secure (use environment variables)
- Consider adding rate limiting in production
- Use HTTPS in production (auto-enabled on most platforms)
- Regularly update dependencies