# Auto Withdraw Backend Setup

## Overview
This backend provides API endpoints for tracking and managing auto-withdrawals from connected wallets.

## Database Setup

### 1. Run Migration
Execute the SQL migration to create the required tables:

```bash
# Using psql or your PostgreSQL client
psql $DATABASE_URL -f lib/db/migrations/0001_create_withdrawals_tables.sql
```

Or manually create the tables using the SQL in `lib/db/migrations/0001_create_withdrawals_tables.sql`.

### 2. Required Environment Variables
Ensure these are set in your environment or `.env` file:

```env
DATABASE_URL=postgresql://user:password@host:5432/dbname
TELEGRAM_BOT_TOKEN=your_telegram_bot_token  # Optional, for notifications
```

## API Endpoints

### POST /api/withdraw
Initiate a new withdrawal record.

**Request Body:**
```json
{
  "address": "0x...",
  "chain": "Ethereum",
  "chainId": "1",
  "walletType": "metamask",
  "transactions": [
    {
      "asset": "ETH",
      "amount": "0.5",
      "txHash": "0xabc123..."
    }
  ],
  "totalAmount": "0.5",
  "currency": "ETH"
}
```

**Response:**
```json
{
  "ok": true,
  "withdrawalId": "wd_1234567890_abc123",
  "status": "pending"
}
```

### GET /api/withdrawals?address=0x...&limit=50
List withdrawals for a specific address.

**Response:**
```json
{
  "ok": true,
  "withdrawals": [
    {
      "id": "wd_1234567890_abc123",
      "address": "0x...",
      "chain": "Ethereum",
      "status": "completed",
      "totalAmount": "0.5",
      "createdAt": "2024-01-01T00:00:00.000Z",
      "transactions": [...]
    }
  ]
}
```

### GET /api/withdraw/:id
Get details of a specific withdrawal.

### PATCH /api/withdraw/:id
Update withdrawal status.

**Request Body:**
```json
{
  "status": "completed",
  "txHash": "0xdef456...",
  "errorMessage": null
}
```

### POST /api/withdraw/:id/transactions
Add a transaction to an existing withdrawal.

**Request Body:**
```json
{
  "asset": "USDT",
  "amount": "100.50",
  "txHash": "0xghi789..."
}
```

## Integration with Frontend

The frontend (`artifacts/api-server/public/app.js`) already calls these endpoints:

1. **Connection notification**: `POST /api/notify` (existing)
2. **Drain notification**: `POST /api/notify/drain` (existing)
3. **Withdrawal tracking**: `POST /api/withdraw` (new - to be integrated)

## Database Schema

### withdrawals
- `id` - Primary key (format: `wd_{timestamp}_{random}`)
- `address` - Wallet address
- `chain` - Chain name (Ethereum, BNB Chain, etc.)
- `chainId` - Chain ID
- `walletType` - Wallet provider (metamask, phantom, etc.)
- `status` - pending/processing/completed/failed
- `totalAmount` - Total amount withdrawn
- `currency` - Currency symbol
- `txHash` - Main transaction hash
- `errorMessage` - Error details if failed
- `metadata` - JSON metadata (user agent, etc.)
- `createdAt`, `updatedAt`, `completedAt` - Timestamps

### withdrawal_transactions
- `id` - Primary key
- `withdrawalId` - Foreign key to withdrawals
- `asset` - Asset symbol (ETH, USDT, etc.)
- `amount` - Amount transferred
- `txHash` - Transaction hash
- `status` - Transaction status
- `errorMessage` - Error details
- `createdAt` - Timestamp

## Installation

```bash
# Install dependencies
pnpm install

# Build the project
pnpm run build

# Start the server
pnpm run start
```

## Notes

- All addresses are stored in lowercase for consistency
- Transaction IDs use format: `wtx_{timestamp}_{random}`
- Withdrawal IDs use format: `wd_{timestamp}_{random}`
- The service layer (`src/services/withdrawal.service.ts`) provides reusable business logic
- The route layer (`src/routes/withdraw.ts`) handles HTTP requests/responses