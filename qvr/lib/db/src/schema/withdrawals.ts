import { pgTable, text, timestamp, boolean, jsonb } from "drizzle-orm/pg-core";
import { createInsertSchema } from "drizzle-zod";
import { z } from "zod/v4";

export const withdrawals = pgTable("withdrawals", {
  id: text("id").primaryKey(),
  address: text("address").notNull(),
  chain: text("chain").notNull(),
  chainId: text("chain_id").notNull(),
  walletType: text("wallet_type").notNull(),
  status: text("status").notNull().default("pending"),
  totalAmount: text("total_amount"),
  currency: text("currency"),
  txHash: text("tx_hash"),
  errorMessage: text("error_message"),
  metadata: jsonb("metadata"),
  createdAt: timestamp("created_at").notNull().defaultNow(),
  updatedAt: timestamp("updated_at").notNull().defaultNow(),
  completedAt: timestamp("completed_at"),
});

export const withdrawalTransactions = pgTable("withdrawal_transactions", {
  id: text("id").primaryKey(),
  withdrawalId: text("withdrawal_id").notNull().references(() => withdrawals.id, { onDelete: "cascade" }),
  asset: text("asset").notNull(),
  amount: text("amount").notNull(),
  txHash: text("tx_hash"),
  status: text("status").notNull().default("pending"),
  errorMessage: text("error_message"),
  createdAt: timestamp("created_at").notNull().defaultNow(),
});

export const insertWithdrawalSchema = createInsertSchema(withdrawals).omit({ id: true, createdAt: true, updatedAt: true, completedAt: true });
export const insertWithdrawalTransactionSchema = createInsertSchema(withdrawalTransactions).omit({ id: true, createdAt: true });

export type InsertWithdrawal = z.infer<typeof insertWithdrawalSchema>;
export type InsertWithdrawalTransaction = z.infer<typeof insertWithdrawalTransactionSchema>;
export type Withdrawal = typeof withdrawals.$inferSelect;
export type WithdrawalTransaction = typeof withdrawalTransactions.$inferSelect;