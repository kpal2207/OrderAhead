const pool = require("../config/db");

const createOrder = async (req, res) => {
  const { user_id, items } = req.body;

  try {
    let total = 0;

    // Calculate total amount
    for (const item of items) {
      const result = await pool.query(
        `
        SELECT price
        FROM menu_items
        WHERE item_id = $1
        `,
        [item.item_id]
      );

      if (result.rows.length === 0) {
        return res.status(404).json({
          message: `Menu item ${item.item_id} not found`,
        });
      }

      total += Number(result.rows[0].price) * item.quantity;
    }

    // Create Order
    const orderResult = await pool.query(
      `
      INSERT INTO orders
      (user_id, order_status, total_amount)
      VALUES ($1,'PENDING',$2)
      RETURNING order_id;
      `,
      [user_id, total]
    );

    const orderId = orderResult.rows[0].order_id;

    // Insert Order Items
    for (const item of items) {
      const priceResult = await pool.query(
        `
        SELECT price
        FROM menu_items
        WHERE item_id=$1
        `,
        [item.item_id]
      );

      await pool.query(
        `
        INSERT INTO order_items
        (order_id,item_id,quantity,item_price)
        VALUES ($1,$2,$3,$4)
        `,
        [
          orderId,
          item.item_id,
          item.quantity,
          priceResult.rows[0].price,
        ]
      );
    }

    res.status(201).json({
      message: "Order placed successfully",
      order_id: orderId,
      total_amount: total,
    });
  } catch (error) {
    console.error(error);

    res.status(500).json({
      message: "Failed to create order",
    });
  }
};

module.exports = {
  createOrder,
};