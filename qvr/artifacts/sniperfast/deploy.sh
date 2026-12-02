#!/bin/bash

# SniperFast Deployment Script
# Usage: ./deploy.sh [platform]

set -e

PLATFORM=${1:-"vercel"}

echo "🚀 Deploying SniperFast to $PLATFORM..."

case $PLATFORM in
  vercel)
    echo "📦 Deploying to Vercel..."
    if command -v vercel &> /dev/null; then
      vercel --prod
    else
      echo "❌ Vercel CLI not installed. Install with: npm i -g vercel"
      echo "📝 Or deploy manually at: https://vercel.com/new"
    fi
    ;;

  render)
    echo "📦 Deploying to Render..."
    echo "📝 Deploy manually at: https://render.com/deploy"
    echo "📋 Use configuration:"
    echo "   - Build Command: npm install"
    echo "   - Start Command: node serve.cjs"
    echo "   - Environment: Node 18"
    ;;

  railway)
    echo "📦 Deploying to Railway..."
    if command -v railway &> /dev/null; then
      railway up
    else
      echo "❌ Railway CLI not installed. Install with: npm i -g @railway/cli"
      echo "📝 Or deploy manually at: https://railway.app/new"
    fi
    ;;

  docker)
    echo "📦 Building Docker image..."
    docker build -t sniperfast .
    echo "🐳 Running container..."
    docker run -p 3000:3000 --env-file .env sniperfast
    ;;

  local)
    echo "📦 Running locally..."
    if [ ! -f ".env" ]; then
      echo "⚠️  Creating .env file from template..."
      cp .env.example .env
      echo "📝 Please edit .env file with your configuration"
    fi
    node serve.cjs
    ;;

  *)
    echo "❌ Unknown platform: $PLATFORM"
    echo "📋 Available platforms: vercel, render, railway, docker, local"
    exit 1
    ;;
esac

echo "✅ Deployment process started!"