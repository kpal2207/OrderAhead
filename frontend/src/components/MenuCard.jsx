import { useState } from "react";
import {
  FiHeart,
  FiClock,
  FiPlus
} from "react-icons/fi";

import "../styles/MenuCard.css";

function MenuCard({ item, cart, setCart }) {

  const [favorite, setFavorite] = useState(false);

  const imageMap = {
    Pizza: "🍕",
    Burger: "🍔",
    Coffee: "☕",
    Tea: "🍵",
    Sandwich: "🥪",
    Pasta: "🍝",
    Fries: "🍟",
    Salad: "🥗",
    Juice: "🧃",
    IceCream: "🍨"
  };

  const emoji =
    imageMap[item.category] ||
    "🍽️";

  const addToCart = () => {
    const existingItem = cart.find(
      (food) => food.item_id === item.item_id
    );

    if (existingItem) {
      setCart(
        cart.map((food) =>
          food.item_id === item.item_id
            ? {
                ...food,
                quantity: food.quantity + 1,
              }
            : food
        )
      );
    } else {
      setCart([
        ...cart,
        {
          ...item,
          quantity: 1,
        },
      ]);
    }
  };

  return (
    <article className="menu-card">

      <button
        className={`favorite-btn ${
          favorite ? "active" : ""
        }`}
        onClick={() => setFavorite(!favorite)}
      >
        <FiHeart />
      </button>

      <div className="food-image">
        {emoji}
      </div>

      <div className="menu-info">

        <h3>{item.name}</h3>

        <p>{item.description}</p>

        <div className="badges">

          {item.is_veg && (
            <span className="badge veg">
              Veg
            </span>
          )}

          {item.is_jain && (
            <span className="badge jain">
              Jain
            </span>
          )}

        </div>

        <div className="bottom-row">

          <span className="price">
            ₹{item.price}
          </span>

          <span className="time">
            <FiClock />
            15 min
          </span>

        </div>

      </div>

      <button
        className="add-btn"
        onClick={addToCart}
      >
        <FiPlus />
        Add
      </button>

    </article>
  );
}

export default MenuCard;