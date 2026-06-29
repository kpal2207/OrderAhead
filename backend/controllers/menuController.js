const pool = require("../config/db");

const getMenu = async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT *
      FROM menu_items
      ORDER BY item_name;
    `);

    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({
      message: "Failed to fetch menu"
    });
  }
};

const getMenuById = async (req, res) => {
  try {
    const id = req.params.id;

    const result = await pool.query(
      `
      SELECT
        item_id,
        item_name,
        description,
        price,
        preparation_time,
        is_available
      FROM menu_items
      WHERE item_id = $1;
      `,
      [id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "Menu item not found"
      });
    }

    res.json(result.rows[0]);
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Failed to fetch menu item"
    });
  }
};

module.exports = {
  getMenu,
  getMenuById,
};