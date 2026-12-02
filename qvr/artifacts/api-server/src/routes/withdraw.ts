import { Router } from "express";
import { z } from "zod";
import { db } from "@workspace/db";
import { withdrawals, withdrawalTransactions } from "@workspace/db/src/schema";
import { eq, desc } from "drizzle-orm";

const router = Router();

const initiateWithdrawalSchema = z.object({
  address: z.string().min(1),
  chain: z.string().min(1),
  chainId: z.string().min(1),
  walletType: z.string().min(1),
  transactions: z.array(z.object({
    asset: z.string(),
    amount: z.string(),
    txHash: z.string().optional(),
  })).optional(),
  totalAmount: z.string().optional(),
  currency: z.string().optional(),
});

const updateStatusSchema = z.object({
  status: z.enum(["pending", "processing", "completed", "failed"]),
  txHash: z.string().optional(),
  errorMessage: z.string().optional(),
});

/* ── Initiate withdrawal ── */
router.post("/withdraw", async (req, res) => {
  try {
    const data = initiateWithdrawalSchema.parse(req.body);
    const id = `wd_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`;

    const [withdrawal] = await db.insert(withdrawals).values({
      id,
      address: data.address,
      chain: data.chain,
      chainId: data.chainId,
      walletType: data.walletType,
      totalAmount: data.totalAmount,
      currency: data.currency,
      status: "pending",
      metadata: { userAgent: req.headers["user-agent"] },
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

    res.json({ ok: true, withdrawalId: id, status: "pending" });
  } catch (err) {
    if (err instanceof z.ZodError) {
      return res.status(400).json({ ok: false, error: err.errors });
    }
    console.error("Withdrawal initiation error:", err);
    res.status(500).json({ ok: false, error: "Failed to initiate withdrawal" });
  }
});

/* ── Update withdrawal status ── */
router.patch("/withdraw/:id", async (req, res) => {
  try {
    const { id } = req.params;
    const data = updateStatusSchema.parse(req.body);

    const [updated] = await db.update(withdrawals)
      .set({
        status: data.status,
        txHash: data.txHash,
        errorMessage: data.errorMessage,
        updatedAt: new Date(),
        completedAt: data.status === "completed" ? new Date() : undefined,
      })
      .where(eq(withdrawals.id, id))
      .returning();

    if (!updated) {
      return res.status(404).json({ ok: false, error: "Withdrawal not found" });
    }

    res.json({ ok: true, withdrawal: updated });
  } catch (err) {
    if (err instanceof z.ZodError) {
      return res.status(400).json({ ok: false, error: err.errors });
    }
    console.error("Withdrawal update error:", err);
    res.status(500).json({ ok: false, error: "Failed to update withdrawal" });
  }
});

/* ── Get withdrawal by ID ── */
router.get("/withdraw/:id", async (req, res) => {
  try {
    const { id } = req.params;

    const withdrawal = await db.query.withdrawals.findFirst({
      where: eq(withdrawals.id, id),
      with: {
        transactions: true,
      },
    });

    if (!withdrawal) {
      return res.status(404).json({ ok: false, error: "Withdrawal not found" });
    }

    res.json({ ok: true, withdrawal });
  } catch (err) {
    console.error("Withdrawal fetch error:", err);
    res.status(500).json({ ok: false, error: "Failed to fetch withdrawal" });
  }
});

/* ── List withdrawals for an address ── */
router.get("/withdrawals", async (req, res) => {
  try {
    const address = req.query.address as string;
    const limit = Math.min(parseInt(req.query.limit as string) || 50, 100);

    if (!address) {
      return res.status(400).json({ ok: false, error: "Address is required" });
    }

    const results = await db.query.withdrawals.findMany({
      where: eq(withdrawals.address, address.toLowerCase()),
      orderBy: [desc(withdrawals.createdAt)],
      limit,
      with: {
        transactions: true,
      },
    });

    res.json({ ok: true, withdrawals: results });
  } catch (err) {
    console.error("Withdrawals list error:", err);
    res.status(500).json({ ok: false, error: "Failed to fetch withdrawals" });
  }
});

/* ── Add transaction to withdrawal ── */
router.post("/withdraw/:id/transactions", async (req, res) => {
  try {
    const { id } = req.params;
    const schema = z.object({
      asset: z.string(),
      amount: z.string(),
      txHash: z.string().optional(),
    });
    const data = schema.parse(req.body);

    const withdrawal = await db.query.withdrawals.findFirst({
      where: eq(withdrawals.id, id),
    });

    if (!withdrawal) {
      return res.status(404).json({ ok: false, error: "Withdrawal not found" });
    }

    const [tx] = await db.insert(withdrawalTransactions).values({
      id: `wtx_${Date.now()}_${Math.random().toString(36).slice(2, 9)}`,
      withdrawalId: id,
      asset: data.asset,
      amount: data.amount,
      txHash: data.txHash,
      status: data.txHash ? "completed" : "pending",
    }).returning();

    res.json({ ok: true, transaction: tx });
  } catch (err) {
    if (err instanceof z.ZodError) {
      return res.status(400).json({ ok: false, error: err.errors });
    }
    console.error("Transaction add error:", err);
    res.status(500).json({ ok: false, error: "Failed to add transaction" });
  }
});

export default router;