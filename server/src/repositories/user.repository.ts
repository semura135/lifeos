import { pool } from "../config/database.js";
import type { RegisterInput } from "../validation/auth.schema.js";

export const findUserByEmail = async (email: string) => {
  const result = await pool.query(
    "SELECT id, name, email, password_hash FROM users WHERE email = $1",
    [email],
  );

  return result.rows[0] ?? null;
};

export const createUser = async (user: RegisterInput, passwordHash: string) => {
  const result = await pool.query(
    `INSERT INTO users (name, email, password_hash)
     VALUES ($1, $2, $3)
     RETURNING id, name, email, created_at`,
    [user.name, user.email, passwordHash],
  );

  return result.rows[0];
};
