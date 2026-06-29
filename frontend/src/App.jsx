import { Routes, Route } from "react-router-dom";

import DashboardLayout from "./layouts/DashboardLayout";

import Dashboard from "./pages/Dashboard";
import Favorites from "./pages/Favorites";
import Orders from "./pages/Orders";
import Settings from "./pages/Settings";
import Success from "./pages/Success";

function App() {
  return (
    <Routes>

      {/* Dashboard Layout */}
      <Route element={<DashboardLayout />}>
        <Route index element={<Dashboard />} />
        <Route path="favorites" element={<Favorites />} />
        <Route path="orders" element={<Orders />} />
        <Route path="settings" element={<Settings />} />
      </Route>

      {/* Standalone Success Page */}
      <Route
        path="/success"
        element={<Success />}
      />

    </Routes>
  );
}

export default App;