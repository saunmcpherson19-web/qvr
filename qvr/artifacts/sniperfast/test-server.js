// Test script to verify the server works
const http = require('http');

console.log('🧪 Testing SniperFast server...');

// Start the server
const server = require('./serve.cjs');

// Give server time to start
setTimeout(() => {
  const options = {
    hostname: 'localhost',
    port: 3000,
    path: '/api/health',
    method: 'GET',
    timeout: 5000
  };

  console.log('📡 Sending health check request...');
  
  const req = http.request(options, (res) => {
    console.log(`✅ Health check status: ${res.statusCode}`);
    
    let data = '';
    res.on('data', (chunk) => {
      data += chunk;
    });
    
    res.on('end', () => {
      try {
        const json = JSON.parse(data);
        console.log(`📊 Health check response:`, json);
        console.log('🎉 Server is working correctly!');
        process.exit(0);
      } catch (e) {
        console.log(`❌ Could not parse response: ${data}`);
        process.exit(1);
      }
    });
  });

  req.on('error', (e) => {
    console.log(`❌ Health check failed: ${e.message}`);
    process.exit(1);
  });

  req.on('timeout', () => {
    console.log('❌ Health check timed out');
    req.destroy();
    process.exit(1);
  });

  req.end();
}, 2000);