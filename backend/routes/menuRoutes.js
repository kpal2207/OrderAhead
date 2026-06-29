const express = require("express");
const router = express.Router();

const {
  getMenu,
  getMenuById,
} = require("../controllers/menuController");

router.get("/", getMenu);
router.get("/:id", getMenuById);

module.exports = router;