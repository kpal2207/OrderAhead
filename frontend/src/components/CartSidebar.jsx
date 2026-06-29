import {
  FiPlus,
  FiMinus,
  FiShoppingBag,
} from "react-icons/fi";

import axios from "axios";
import { useNavigate } from "react-router-dom";

import "../styles/CartSidebar.css";

function CartSidebar({ cart, setCart }) {

  const navigate = useNavigate();

  console.log("Cart received:", cart);

  const increase = (id) => {
    setCart(
      cart.map((item) =>
        item.item_id === id
          ? { ...item, quantity: item.quantity + 1 }
          : item
      )
    );
  };

  const decrease = (id) => {
    setCart(
      cart
        .map((item) =>
          item.item_id === id
            ? { ...item, quantity: item.quantity - 1 }
            : item
        )
        .filter((item) => item.quantity > 0)
    );
  };

  const subtotal = cart.reduce(
    (sum, item) => sum + item.price * item.quantity,
    0
  );

  const gst = subtotal * 0.05;

  const total = subtotal + gst;

  const eta =
    cart.length === 0
      ? 0
      : Math.max(
          ...cart.map((item) => item.preparation_time)
        );

  const handlePlaceOrder = async () => {

    if (cart.length === 0) {
      alert("Cart is empty");
      return;
    }

    try {

      const payload = {

        user_id: 1,

        items: cart.map((item) => ({
          item_id: item.item_id,
          quantity: item.quantity,
        })),

      };

      const response = await axios.post(
        "http://localhost:3000/orders",
        payload
      );

      alert(
        `Order #${response.data.order_id} placed successfully!`
      );

      setCart([]);

      navigate("/success", {
        state: response.data,
      });

    } catch (error) {

      console.error(error);

      alert("Failed to place order");

    }

  };

  return (
    <aside className="cart-sidebar">

      <h2>
        <FiShoppingBag />
        Current Order
      </h2>

      {cart.length === 0 ? (
        <div className="empty-cart">
          Your cart is empty.
        </div>
      ) : (
        <>
          <div className="cart-items">

            {cart.map((item) => (

              <div
                className="cart-item"
                key={item.item_id}
              >

                <div>

                  <h4>{item.item_name}</h4>

                  <p>
                    ₹{item.price}
                  </p>

                </div>

                <div className="qty-controls">

                  <button
                    onClick={() => decrease(item.item_id)}
                  >
                    <FiMinus />
                  </button>

                  <span>
                    {item.quantity}
                  </span>

                  <button
                    onClick={() => increase(item.item_id)}
                  >
                    <FiPlus />
                  </button>

                </div>

              </div>

            ))}

          </div>

          <div className="cart-summary">

            <div>
              <span>Subtotal</span>
              <span>₹{subtotal.toFixed(2)}</span>
            </div>

            <div>
              <span>GST (5%)</span>
              <span>₹{gst.toFixed(2)}</span>
            </div>

            <div className="total-row">
              <span>Total</span>
              <span>₹{total.toFixed(2)}</span>
            </div>

            <div className="eta">
              ETA : {eta} mins
            </div>

            <button
              className="checkout-btn"
              onClick={handlePlaceOrder}
            >
              Place Order
            </button>

          </div>
        </>
      )}

    </aside>
  );
}

export default CartSidebar;