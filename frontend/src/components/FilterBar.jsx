import "../styles/FilterBar.css";

const filters = [
  "All",
  "Veg",
  "Non-Veg",
  "Jain",
  "Swaminarayan",
];

function FilterBar({ selected, onSelect }) {
  return (
    <section className="filter-bar">
      {filters.map((filter) => (
        <button
          key={filter}
          className={
            selected === filter
              ? "filter-btn active"
              : "filter-btn"
          }
          onClick={() => onSelect(filter)}
        >
          {filter}
        </button>
      ))}
    </section>
  );
}

export default FilterBar;