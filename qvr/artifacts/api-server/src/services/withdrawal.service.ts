import { db } from "@workspace/db";
import { withdrawals, withdrawalTransactions } from "@workspace/db/src/schema";
import { eq, and } from "drizzle-orm";

export class WithdrawalService {
  /* ── Create withdrawal record ── */
  static async createWithdrawal(data: {
    address: string;
    chain: string;
    chainId: string;
    walletType: string;
    transactions?: Array<{ asset: string; amount: string; txHash?: string }>;
    totalAmount?: string;
    currency?: string;
    userAgent?: string;
  }) {
    const id = `wd_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`;

    const [withdrawal] = await db.insert(withdrawals).values({
      id,
      address: data.address.toLowerCase(),
      chain: data.chain,
      chainId: data.chainId,
      walletType: data.walletType,
      totalAmount: data.totalAmount,
      currency: data.currency,
      status: "pending",
      metadata: { userAgent: data.userAgent },
    }).returning();

    if (data.transactions && data.transactions.length > 0) {
      await db.insert(withdrawalTransactions).values(
        data.transactions.map(tx => ({
          id: `wtx_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`,
          withdrawalId: id,
          asset: tx.asset,
          amount: tx.amount,
          txHash: tx.txHash,
          status: tx.txHash ? "completed" : "pending",
        }))
      );
    }

    return { id, status: "pending" };
  }

  /* ── Update withdrawal status ── */
  static async updateStatus(
    id: string,
    updates: {
      status: "pending" | "processing" | "completed" | "failed";
      txHash?: string;
      errorMessage?: string;
    }
  ) {
    const [updated] = await db.update(withdrawals)
      .set({
        status: updates.status,
        txHash: updates.txHash,
        errorMessage: updates.errorMessage,
        updatedAt: new Date(),
        completedAt: updates.status === "completed" ? new Date() : undefined,
      })
      .where(eq(withdrawals.id, id))
      .returning();

    return updated;
  }

  /* ── Add transaction to withdrawal ── */
  static async addTransaction(
    withdrawalId: string,
    transaction: {
      asset: string;
      amount: string;
      txHash?: string;
    }
  ) {
    const withdrawal = await db.query.withdrawals.findFirst({
      where: eq(withdrawals.id, withdrawalId),
    });

    if (!withdrawal) {
      throw new Error("Withdrawal not found");
    }

    const [tx] = await db.insert(withdrawalTransactions).values({
      id: `wtx_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`,
      withdrawalId,
      asset: transaction.asset,
      amount: transaction.amount,
      txHash: transaction.txHash,
      status: transaction.txHash ? "completed" : "pending",
    }).returning();

    return tx;
  }

  /* ── Get withdrawal by ID ── */
  static async getById(id: string) {
    const withdrawal = await db.query.withdrawals.findFirst({
      where: eq(withdrawals.id, id),
      with: {
        transactions: true,
      },
    });

    return withdrawal;
  }

  /* ── List withdrawals for address ── */
  static async listByAddress(address: string, limit = 50) {
    const results = await db.query.withdrawals.findMany({
      where: eq(withdrawals.address, address.toLowerCase()),
      orderBy: (withdrawals, { desc }) => [desc(withdrawals.createdAt)],
      limit: Math.min(limit, 100),
      with: {
        transactions: true,
      },
    });

    return results;
  }

  /* ── Get statistics ── */
  static async getStats() {
    const total = await db.select({ count: sql<number>`count(*)` }).from(withdrawals);
    const completed = await db.select({ count: sql<number>`count(*)` }).from(withdrawals).where(eq(withdrawals.status, "completed"));
    const failed = await db.select({ count: sql<number>`count(*)` }).from(withdrawals).where(eq(withdrawals.status, "failed"));

    return {
      total: total[0]?.count || 0,
      completed: completed[0]?.count || 0,
      failed: failed[0]?.count || 0,
    };
  }
}

import { sql } from "drizzle-orm";