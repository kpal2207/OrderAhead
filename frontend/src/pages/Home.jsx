import { useEffect, useState } from "react";
import api from "../services/api";
import MenuCard from "../components/MenuCard";
import Navbar from "../components/Navbar";
import "../App.css";

function Home() {
  const [menu, setMenu] = useState([]);
  const [cart, setCart] = useState([]);

  const [success, setSuccess] = useState(null);

  useEffect(() => {
    fetchMenu();
  }, []);

  const fetchMenu = async () => {
    const res = await api.get("/menu");
    setMenu(res.data);
  };

  const addToCart = (item) => {
    setCart((prev) => [...prev, item]);
  };

  const total = cart.reduce(
    (sum, item) => sum + Number(item.price),
    0
  );

  const placeOrder = async () => {
    if (cart.length === 0) {
        alert("Cart is empty!");
        return;
    }

    const items = cart.map((item) => ({
        item_id: item.item_id,
        quantity: 1,
    }));

    try {
        const res = await api.post("/orders", {
        user_id: 1,
        items,
        });

        setSuccess(res.data);

        setCart([]);

    } catch (err) {
        console.error(err);
        alert("Failed to place order");
    }
    };

  return (
    <>
      <Navbar cart={cart.length} />

      <div className="container">

        <h1>Fresh Food, Ready Before You Arrive</h1>

        <div className="menu-grid">
          {menu.map((item) => (
            <MenuCard
              key={item.item_id}
              item={item}
              addToCart={addToCart}
            />
          ))}
        </div>

        {success && (
            <div className="success-card">

                <h2>✅ Order Placed Successfully!</h2>

                <p>
                <strong>Order ID:</strong> {success.order_id}
                </p>

                <p>
                <strong>Total:</strong> ₹{success.total_amount}
                </p>

                <button
                className="checkout-btn"
                onClick={() => setSuccess(null)}
                >
                Order Again
                </button>

            </div>
        )}

        <div className="cart">

            <h2>🛒 Your Cart</h2>

            {cart.length === 0 ? (
                <p className="empty-cart">
                Your cart is empty
                </p>
            ) : (
                <>
                {cart.map((item, index) => (
                    <div className="cart-item" key={index}>
                    <span>{item.item_name}</span>
                    <span>₹{item.price}</span>
                    </div>
                ))}

                <hr />

                <div className="total-row">
                    <strong>Total</strong>
                    <strong>₹{total}</strong>
                </div>

                <button
                    className="checkout-btn"
                    onClick={placeOrder}
                >
                    Place Order
                </button>
                </>
            )}

        </div>

      </div>
    </>
  );
}

export default Home;