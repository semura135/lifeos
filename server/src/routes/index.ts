import { Router } from "express";
import { pool } from "../config/database.js";
import { sendSuccess } from "../utils/api-response.js";
import authRoutes from "./auth.routes.js";

const router = Router();
router.use("/auth", authRoutes);

router.get("/health", (req, res) => {
  return sendSuccess(res, {
    message: "LifeOS API is running!",
  });
});

router.get("/health/db", async (req, res) => {
  try {
    await pool.query("SELECT 1");

    return sendSuccess(res, {
      message: "Database connection is healthy!",
    });
  } catch (error) {
    console.error("Database health check failed:", error);

    return res.status(503).json({
      status: "error",
      message: "Database service unavailable.",
    });
  }
});

export default router;
