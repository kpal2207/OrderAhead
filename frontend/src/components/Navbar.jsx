import {
  FiSearch,
  FiBell,
  FiSettings
} from "react-icons/fi";

import "../styles/Navbar.css";

function Navbar() {
  return (
    <header className="navbar">

      <div className="nav-right">

        <FiBell className="icon" />

        <FiSettings className="icon" />

      </div>

    </header>
  );
}

export default Navbar;