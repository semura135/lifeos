import type { Response } from "express";

interface ApiResponseOptions {
  message: string;
  data?: unknown;
}

export const sendSuccess = (
  res: Response,
  options: ApiResponseOptions,
  statusCode = 200,
) => {
  return res.status(statusCode).json({
    status: "success",
    message: options.message,
    ...(options.data !== undefined && { data: options.data }),
  });
};
