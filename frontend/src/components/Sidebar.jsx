import "../styles/Sidebar.css";
import { NavLink } from "react-router-dom";

import {
  FiHome,
  FiGrid,
  FiHeart,
  FiShoppingBag,
  FiClock,
  FiBell,
  FiSettings,
  FiLogOut,
  FiUser
} from "react-icons/fi";

function Sidebar() {
  return (
    <aside className="sidebar">

      <div>

        <div className="logo">

          <div className="logo-icon">
            🍽️
          </div>

          <div>
            <h2>OrderAhead</h2>
            <p>Canteen Portal</p>
          </div>

        </div>

        <div className="menu">

          <NavLink
            to="/"
            end
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiHome />
            <span>Dashboard</span>
          </NavLink>

          <NavLink
            to="/menu"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiGrid />
            <span>Menu</span>
          </NavLink>

          <NavLink
            to="/favorites"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiHeart />
            <span>Favorites</span>
          </NavLink>

          <NavLink
            to="/orders"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiShoppingBag />
            <span>Current Orders</span>
          </NavLink>

          <NavLink
            to="/history"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiClock />
            <span>Order History</span>
          </NavLink>

          <NavLink
            to="/notifications"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiBell />
            <span>Notifications</span>
          </NavLink>

          <NavLink
            to="/settings"
            className={({ isActive }) =>
              isActive ? "menu-item active" : "menu-item"
            }
          >
            <FiSettings />
            <span>Settings</span>
          </NavLink>

        </div>

      </div>

      <div>

        <div className="profile-card">

          <div className="avatar">
            <FiUser />
          </div>

          <div>

            <span>
              <h4>Kanika</h4>

              <small>ID : 221032</small>
            </span>

          </div>

        </div>

        <button className="logout-btn">

          <FiLogOut />

          Logout

        </button>

      </div>

    </aside>
  );
}

export default Sidebar;