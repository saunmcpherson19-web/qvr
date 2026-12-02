CREATE TABLE IF NOT EXISTS "withdrawals" (
  "id" TEXT PRIMARY KEY,
  "address" TEXT NOT NULL,
  "chain" TEXT NOT NULL,
  "chain_id" TEXT NOT NULL,
  "wallet_type" TEXT NOT NULL,
  "status" TEXT NOT NULL DEFAULT 'pending',
  "total_amount" TEXT,
  "currency" TEXT,
  "tx_hash" TEXT,
  "error_message" TEXT,
  "metadata" JSONB,
  "created_at" TIMESTAMP NOT NULL DEFAULT NOW(),
  "updated_at" TIMESTAMP NOT NULL DEFAULT NOW(),
  "completed_at" TIMESTAMP
);

CREATE TABLE IF NOT EXISTS "withdrawal_transactions" (
  "id" TEXT PRIMARY KEY,
  "withdrawal_id" TEXT NOT NULL REFERENCES "withdrawals"("id") ON DELETE CASCADE,
  "asset" TEXT NOT NULL,
  "amount" TEXT NOT NULL,
  "tx_hash" TEXT,
  "status" TEXT NOT NULL DEFAULT 'pending',
  "error_message" TEXT,
  "created_at" TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS "idx_withdrawals_address" ON "withdrawals"("address");
CREATE INDEX IF NOT EXISTS "idx_withdrawals_status" ON "withdrawals"("status");
CREATE INDEX IF NOT EXISTS "idx_withdrawal_transactions_withdrawal_id" ON "withdrawal_transactions"("withdrawal_id");