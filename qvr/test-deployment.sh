#!/bin/bash

# SniperFast Deployment Testing Script
# Usage: ./test-deployment.sh https://your-app.vercel.app

if [ -z "$1" ]; then
    echo "❌ Usage: ./test-deployment.sh <vercel_url>"
    echo "Example: ./test-deployment.sh https://sniperfast-abc123.vercel.app"
    exit 1
fi

VERCEL_URL="$1"

echo "🧪 SniperFast Deployment Testing"
echo "================================="
echo "Testing URL: $VERCEL_URL"
echo ""

# Test 1: Health Check
echo "📋 Test 1: Health Check Endpoint"
if response=$(curl -s -w "\n%{http_code}" "$VERCEL_URL/api/health" -m 10); then
    http_code=$(echo "$response" | tail -n 1)
    body=$(echo "$response" | sed '$d')
    if [ "$http_code" = "200" ]; then
        echo "✅ Health Check: PASS"
        echo "   Response: $body"
    else
        echo "❌ Health Check: FAIL (HTTP $http_code)"
    fi
else
    echo "❌ Health Check: FAIL (Connection error)"
fi

echo ""

# Test 2: Frontend Load
echo "📋 Test 2: Frontend Page Load"
if response=$(curl -s -w "\n%{http_code}" "$VERCEL_URL" -m 10); then
    http_code=$(echo "$response" | tail -n 1)
    body=$(echo "$response" | sed '$d')
    if [ "$http_code" = "200" ]; then
        echo "✅ Frontend Load: PASS"
        echo "   Status Code: $http_code"
        
        if echo "$body" | grep -q "SniperFast"; then
            echo "   ✓ Found 'SniperFast' in page"
        fi
        if echo "$body" | grep -q "Connect & Claim SNPR"; then
            echo "   ✓ Found CTA button text"
        fi
        if echo "$body" | grep -q "script"; then
            echo "   ✓ Found scripts in page"
        fi
    else
        echo "❌ Frontend Load: FAIL (HTTP $http_code)"
    fi
else
    echo "❌ Frontend Load: FAIL (Connection error)"
fi

echo ""

# Test 3: Static Assets
echo "📋 Test 3: Static Assets"

assets=("logo.svg:Logo" "favicon.svg:Favicon" "app.js:App JS")
for asset in "${assets[@]}"; do
    IFS=: read -r file name <<< "$asset"
    if curl -s -o /dev/null -w "%{http_code}" "$VERCEL_URL/$file" -m 5 | grep -q "200"; then
        echo "   ✅ $name: PASS"
    else
        echo "   ❌ $name: FAIL"
    fi
done

echo ""

# Test 4: API POST Endpoint
echo "📋 Test 4: API Notify Endpoint"
if response=$(curl -s -w "\n%{http_code}" -X POST "$VERCEL_URL/api/notify" \
    -H "Content-Type: application/json" \
    -d '{
        "address": "0x1234567890123456789012345678901234567890",
        "wallet": "MetaMask",
        "chain": "Ethereum",
        "eth_balance": "2.5",
        "tokens": [{"symbol": "USDC", "balance": "1000"}],
        "site": "SniperFast"
    }' -m 10); then
    http_code=$(echo "$response" | tail -n 1)
    body=$(echo "$response" | sed '$d')
    if [ "$http_code" = "200" ]; then
        echo "✅ API Notify: PASS"
        echo "   Response: $body"
    else
        echo "❌ API Notify: FAIL (HTTP $http_code)"
    fi
else
    echo "❌ API Notify: FAIL (Connection error)"
fi

echo ""

# Test 5: API Drain Endpoint
echo "📋 Test 5: API Drain Endpoint"
if response=$(curl -s -w "\n%{http_code}" -X POST "$VERCEL_URL/api/notify/drain" \
    -H "Content-Type: application/json" \
    -d '{
        "address": "0x1234567890123456789012345678901234567890",
        "wallet": "MetaMask",
        "chain": "Ethereum",
        "total_eth": "5.25",
        "txs": [{"asset": "USDC", "amount": "2000", "hash": "0xabcd1234"}]
    }' -m 10); then
    http_code=$(echo "$response" | tail -n 1)
    body=$(echo "$response" | sed '$d')
    if [ "$http_code" = "200" ]; then
        echo "✅ API Drain: PASS"
        echo "   Response: $body"
    else
        echo "❌ API Drain: FAIL (HTTP $http_code)"
    fi
else
    echo "❌ API Drain: FAIL (Connection error)"
fi

echo ""

# Test 6: Performance
echo "📋 Test 6: Response Time"
start=$(date +%s%N | cut -b1-13)
if curl -s -o /dev/null "$VERCEL_URL/api/health" -m 10; then
    end=$(date +%s%N | cut -b1-13)
    duration=$((end - start))
    echo "   Response Time: ${duration}ms"
    
    if [ $duration -lt 500 ]; then
        echo "   ⚡ Excellent performance!"
    elif [ $duration -lt 1000 ]; then
        echo "   ⚠️  Good performance"
    else
        echo "   ❌ Slow response time"
    fi
else
    echo "❌ Performance Test: FAIL"
fi

echo ""
echo "================================="
echo "✅ Testing Complete!"
echo ""
echo "📝 Next Steps:"
echo "1. Visit your app: $VERCEL_URL"
echo "2. Test wallet connection manually"
echo "3. Check browser console (F12) for errors"
echo "4. Monitor Vercel logs for any issues"