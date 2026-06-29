import { FiSearch } from "react-icons/fi";
import "../styles/SearchBar.css";

function SearchBar({ value, onChange }) {
  return (
    <div className="search-bar">
      <FiSearch />

      <input
        type="text"
        placeholder="Search food..."
        value={value}
        onChange={(e) => onChange(e.target.value)}
      />
    </div>
  );
}

export default SearchBar;