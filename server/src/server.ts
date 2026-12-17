import "dotenv/config";
import app from "./app.js";
import { pool } from "./config/database.js";
import { env } from "./config/env.js";

const PORT = env.PORT;

const startServer = async () => {
  try {
    await pool.query("SELECT 1");

    console.log("PostgreSQL connected successfully.");

    app.listen(PORT, () => {
      console.log(`LifeOS server running on http://localhost:${PORT}`);
    });
  } catch (error) {
    console.error("Failed to start LifeOS:", error);
    process.exit(1);
  }
};

startServer();
