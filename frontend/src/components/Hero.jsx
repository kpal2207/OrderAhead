import "../styles/Hero.css";

function Hero() {
  return (
    <section className="hero">

      <div className="hero-content">

        <h1>
          Fresh Food,
          <br />
          Ready Before You Arrive 🍕
        </h1>

        <p>
          Order ahead, skip the queue and enjoy fresh meals
          prepared just in time.
        </p>

        <button
          className="hero-btn"
          onClick={() =>
            document.getElementById("menu-section")?.scrollIntoView({
              behavior: "smooth",
            })
          }
        >
          Explore Menu
        </button>

      </div>

      <div className="hero-image">
        🍔
      </div>

    </section>
  );
}

export default Hero;