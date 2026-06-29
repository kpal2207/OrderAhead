import { useEffect, useState } from "react";
import MenuCard from "./MenuCard";
import CategoryBar from "./CategoryBar";
import FilterBar from "./FilterBar";
import SearchBar from "./SearchBar";
import "../styles/MenuGrid.css";

function MenuGrid({ cart, setCart }) {
  const [menu, setMenu] = useState([]);
  const [selectedCategory, setSelectedCategory] = useState("All");
  const [loading, setLoading] = useState(true);

  const [selectedFilter, setSelectedFilter] = useState("All");
  const [searchTerm, setSearchTerm] = useState("");

  useEffect(() => {
    fetch("http://localhost:3000/menu")
      .then((res) => res.json())
      .then((data) => {
        setMenu(data);
        setLoading(false);
      })
      .catch((err) => {
        console.error(err);
        setLoading(false);
      });
  }, []);

  const categories = [
    "All",
    ...new Set(menu.map((item) => item.category))
  ];

  const filteredMenu = menu.filter((item) => {

    const searchMatch =
      item.item_name
        .toLowerCase()
        .includes(searchTerm.toLowerCase());

    const categoryMatch =
      selectedCategory === "All" ||
      item.category === selectedCategory;

    let filterMatch = true;

    switch (selectedFilter) {

      case "Veg":
        filterMatch = item.is_veg;
        break;

      case "Non-Veg":
        filterMatch = !item.is_veg;
        break;

      case "Jain":
        filterMatch = item.is_jain;
        break;

      case "Swaminarayan":
        filterMatch = item.is_swaminarayan;
        break;

      default:
        filterMatch = true;

    }

    return (
      searchMatch &&
      categoryMatch &&
      filterMatch
    );

  });

  if (loading) {
    return <section className="loading">Loading menu...</section>;
  }

  return (
    <>
      <SearchBar
          value={searchTerm}
          onChange={setSearchTerm}
      />

      <CategoryBar
        categories={categories}
        selected={selectedCategory}
        onSelect={setSelectedCategory}
      />

      <FilterBar
        selected={selectedFilter}
        onSelect={setSelectedFilter}
      />

      <section className="menu-grid">
        {filteredMenu.map((item) => (
          <MenuCard
            key={item.item_id}
            item={item}
            cart={cart}
            setCart={setCart}
          />
        ))}
      </section>
    </>
  );
}

export default MenuGrid;