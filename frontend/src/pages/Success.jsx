import { Link, useLocation } from "react-router-dom";
import { FiCheck, FiClipboard, FiShoppingBag } from "react-icons/fi";

import "../styles/Success.css";

function Success() {

  const { state } = useLocation();

  const orderId = state?.orderId || 11;
  const total = state?.total || 160;

  return (
    <div className="success-page">

      <div className="success-card">

        <div className="success-check">
          <FiCheck />
        </div>

        <h1>
          🎉 Order Placed!
        </h1>

        <p className="subtitle">
          Thank you! Your order has been placed successfully.
        </p>

        <div className="divider"></div>

        <div className="info-row">

          <div className="info-box">

            <div className="info-icon purple">
              <FiClipboard />
            </div>

            <div>
              <p>Order #</p>
              <h2>#{orderId}</h2>
            </div>

          </div>

          <div className="vertical-line"></div>

          <div className="info-box">

            <div className="info-icon green">
              ₹
            </div>

            <div>
              <p>Total Amount</p>
              <h2>₹{total}</h2>
            </div>

          </div>

        </div>

        <div className="status-box">

          <div className="status-icon">
            <FiShoppingBag />
          </div>

          <div>
            <h3>Your food is being prepared.</h3>
            <p>We'll notify you when it's ready.</p>
          </div>

        </div>

        <Link
          to="/"
          className="back-btn"
        >
          ← Back to Menu
        </Link>

      </div>

    </div>
  );
}

export default Success;