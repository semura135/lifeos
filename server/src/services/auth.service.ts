import bcrypt from "bcryptjs";

import {
  findUserByEmail,
  createUser,
} from "../repositories/user.repository.js";
import type { RegisterInput } from "../validation/auth.schema.js";
import { AppError } from "../utils/app-error.js";
import jwt from "jsonwebtoken";
import { env } from "../config/env.js";
import type { LoginInput } from "../validation/auth.schema.js";

export const registerUser = async (input: RegisterInput) => {
  // Check password byte length (bcrypt supports up to 72 bytes)
  if (Buffer.byteLength(input.password, "utf8") > 72) {
    throw new AppError("Password cannot exceed 72 bytes.", 400);
  }

  // Check for an existing account
  const existingUser = await findUserByEmail(input.email);

  if (existingUser) {
    throw new AppError("Email is already registered.", 409);
  }

  // Hash the password
  const passwordHash = await bcrypt.hash(input.password, 12);

  // Save the user
  const user = await createUser(input, passwordHash);

  return user;
};
export const loginUser = async (input: LoginInput) => {
  const user = await findUserByEmail(input.email);

  // Use the same error for unknown email and wrong password
  if (!user || Buffer.byteLength(input.password, "utf8") > 72) {
    throw new AppError("Invalid email or password.", 401);
  }

  const isPasswordValid = await bcrypt.compare(
    input.password,
    user.password_hash,
  );

  if (!isPasswordValid) {
    throw new AppError("Invalid email or password.", 401);
  }

  const token = jwt.sign({ sub: user.id }, env.JWT_SECRET, {
    algorithm: "HS256",
    expiresIn: "1h",
  });

  return {
    token,
    user: {
      id: user.id,
      name: user.name,
      email: user.email,
    },
  };
};
