import type { Request, Response, NextFunction } from "express";
import { registerUser } from "../services/auth.service.js";
import { sendSuccess } from "../utils/api-response.js";

export const register = async (
  req: Request,
  res: Response,
  next: NextFunction,
) => {
  try {
    const user = await registerUser(req.body);

    return sendSuccess(
      res,
      {
        message: "Account created successfully.",
        data: { user },
      },
      201,
    );
  } catch (error) {
    next(error);
  }
};
