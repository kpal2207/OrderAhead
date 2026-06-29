import Hero from "../components/Hero";
import MenuGrid from "../components/MenuGrid";
import { useOutletContext } from "react-router-dom";

import "../styles/dashboard.css";

function Dashboard() {

  const { cart, setCart } = useOutletContext();

  return (
    <>
      <Hero />

      <div id="menu-section">
        <MenuGrid
          cart={cart}
          setCart={setCart}
        />
      </div>
    </>
  );
}

export default Dashboard;