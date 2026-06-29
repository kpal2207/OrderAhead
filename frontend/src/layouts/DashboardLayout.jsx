import { useState } from "react";
import { Outlet } from "react-router-dom";

import Sidebar from "../components/Sidebar";
import Navbar from "../components/Navbar";
import CartSidebar from "../components/CartSidebar";

import "../styles/Dashboard.css";

function DashboardLayout() {

  const [cart, setCart] = useState([]);

  return (
    <div className="dashboard">

      <Sidebar />

      <main className="main">

        <Navbar />

        <Outlet context={{ cart, setCart }} />

      </main>

      <CartSidebar
        cart={cart}
        setCart={setCart}
      />

    </div>
  );
}

export default DashboardLayout;