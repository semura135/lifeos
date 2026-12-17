import pg from "pg";
import { env } from "./env.js";

const { Pool } = pg;

export const pool = new Pool({
  connectionString: env.DATABASE_URL,
});

pool.on("connect", () => {
  console.log("PostgreSQL client connected.");
});

pool.on("error", (error) => {
  console.error("Unexpected PostgreSQL error:", error);
});
