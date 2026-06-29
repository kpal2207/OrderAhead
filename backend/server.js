const app = require("./app");
const pool = require("./config/db");

const PORT = process.env.PORT || 3000;

async function startServer() {
  try {
    const result = await pool.query("SELECT NOW()");

    console.log("✅ Connected to PostgreSQL");
    console.log("Database Time:", result.rows[0].now);

    console.log("process.env.PORT =", process.env.PORT);
    console.log("PORT variable =", PORT);

    app.listen(PORT, () => {
      console.log(`🚀 Server running on http://localhost:${PORT}`);
    });

  } catch (err) {
    console.error("❌ Database Connection Failed");
    console.error(err.message);
  }
}

startServer();