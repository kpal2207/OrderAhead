import "../styles/CategoryBar.css";

function CategoryBar({ categories, selected, onSelect }) {
  return (
    <section className="category-bar">
      {categories.map((category) => (
        <button
          key={category}
          className={
            selected === category
              ? "category-btn active"
              : "category-btn"
          }
          onClick={() => onSelect(category)}
        >
          {category}
        </button>
      ))}
    </section>
  );
}

export default CategoryBar;