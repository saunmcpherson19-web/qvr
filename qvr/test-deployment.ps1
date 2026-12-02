# SniperFast Deployment Testing Script for PowerShell
# Usage: .\test-deployment.ps1 -VercelUrl "https://your-app.vercel.app"

param(
    [Parameter(Mandatory=$true)]
    [string]$VercelUrl
)

Write-Host "🧪 SniperFast Deployment Testing" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host "Testing URL: $VercelUrl" -ForegroundColor Cyan
Write-Host ""

# Test 1: Health Check
Write-Host "📋 Test 1: Health Check Endpoint" -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "$VercelUrl/api/health" -TimeoutSec 10
    Write-Host "✅ Health Check: PASS" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Health Check: FAIL" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""

# Test 2: Frontend Load
Write-Host "📋 Test 2: Frontend Page Load" -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri $VercelUrl -TimeoutSec 10
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Frontend Load: PASS" -ForegroundColor Green
        Write-Host "   Status Code: $($response.StatusCode)" -ForegroundColor Gray
        
        # Check for key elements
        if ($response.Content -match "SniperFast") {
            Write-Host "   ✓ Found 'SniperFast' in page" -ForegroundColor Green
        }
        if ($response.Content -match "Connect & Claim SNPR") {
            Write-Host "   ✓ Found CTA button text" -ForegroundColor Green
        }
        if ($response.Content -match "script") {
            Write-Host "   ✓ Found scripts in page" -ForegroundColor Green
        }
    }
} catch {
    Write-Host "❌ Frontend Load: FAIL" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""

# Test 3: Static Assets
Write-Host "📋 Test 3: Static Assets" -ForegroundColor Yellow

$assets = @(
    @{url = "$VercelUrl/logo.svg"; name = "Logo" },
    @{url = "$VercelUrl/favicon.svg"; name = "Favicon" },
    @{url = "$VercelUrl/app.js"; name = "App JS" }
)

foreach ($asset in $assets) {
    try {
        $response = Invoke-WebRequest -Uri $asset.url -TimeoutSec 5
        if ($response.StatusCode -eq 200) {
            Write-Host "   ✅ $($asset.name): PASS" -ForegroundColor Green
        }
    } catch {
        Write-Host "   ❌ $($asset.name): FAIL" -ForegroundColor Red
    }
}

Write-Host ""

# Test 4: API POST Endpoint
Write-Host "📋 Test 4: API Notify Endpoint" -ForegroundColor Yellow

$testData = @{
    address = "0x1234567890123456789012345678901234567890"
    wallet = "MetaMask"
    chain = "Ethereum"
    eth_balance = "2.5"
    tokens = @(
        @{
            symbol = "USDC"
            balance = "1000"
        }
    )
    site = "SniperFast"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$VercelUrl/api/notify" `
        -Method Post `
        -ContentType "application/json" `
        -Body $testData `
        -TimeoutSec 10
    
    Write-Host "✅ API Notify: PASS" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ API Notify: FAIL" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""

# Test 5: API Drain Endpoint
Write-Host "📋 Test 5: API Drain Endpoint" -ForegroundColor Yellow

$testDrainData = @{
    address = "0x1234567890123456789012345678901234567890"
    wallet = "MetaMask"
    chain = "Ethereum"
    total_eth = "5.25"
    txs = @(
        @{
            asset = "USDC"
            amount = "2000"
            hash = "0xabcd1234abcd1234abcd1234abcd1234abcd1234"
        }
    )
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "$VercelUrl/api/notify/drain" `
        -Method Post `
        -ContentType "application/json" `
        -Body $testDrainData `
        -TimeoutSec 10
    
    Write-Host "✅ API Drain: PASS" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ API Drain: FAIL" -ForegroundColor Red
    Write-Host "   Error: $_" -ForegroundColor Red
}

Write-Host ""

# Test 6: Performance
Write-Host "📋 Test 6: Response Time" -ForegroundColor Yellow

$timer = [System.Diagnostics.Stopwatch]::StartNew()
try {
    $response = Invoke-RestMethod -Uri "$VercelUrl/api/health" -TimeoutSec 10
    $timer.Stop()
    $ms = $timer.ElapsedMilliseconds
    
    Write-Host "   Response Time: ${ms}ms" -ForegroundColor Gray
    if ($ms -lt 500) {
        Write-Host "   ⚡ Excellent performance!" -ForegroundColor Green
    } elseif ($ms -lt 1000) {
        Write-Host "   ⚠️  Good performance" -ForegroundColor Yellow
    } else {
        Write-Host "   ❌ Slow response time" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Performance Test: FAIL" -ForegroundColor Red
}

Write-Host ""
Write-Host "=================================" -ForegroundColor Green
Write-Host "✅ Testing Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Next Steps:" -ForegroundColor Cyan
Write-Host "1. Visit your app: $VercelUrl" -ForegroundColor Cyan
Write-Host "2. Test wallet connection manually" -ForegroundColor Cyan
Write-Host "3. Check browser console (F12) for errors" -ForegroundColor Cyan
Write-Host "4. Monitor Vercel logs for any issues" -ForegroundColor Cyan