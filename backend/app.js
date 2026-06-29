const express = require("express");
const cors = require("cors");

const menuRoutes = require("./routes/menuRoutes");
const orderRoutes = require("./routes/orderRoutes");

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

app.use("/menu", menuRoutes);
app.use("/orders", orderRoutes);

// Test Route
app.get("/", (req, res) => {
  res.json({
    message: "OrderAhead Backend Running 🚀"
  });
});

module.exports = app;