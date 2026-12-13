import express from "express";

const app = express();
const PORT = 5000;

// Middleware
app.use(express.json());

// Health check
app.get("/api/health", (req, res) => {
  res.status(200).json({
    status: "success",
    message: "LifeOS API is running 🚀",
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`LifeOS server running at http://localhost:${PORT}`);
});
