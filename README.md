# 🍽️ OrderAhead

A full-stack food ordering web application that allows users to browse menu items, add products to a cart, and place orders through a modern, responsive interface.

## 🚀 Features

- 🍔 Browse menu by categories
- 🔍 Search menu items
- 🛒 Shopping cart with quantity management
- 📦 Place orders
- 🎨 Modern responsive UI
- ⚡ RESTful backend APIs
- 🗄️ PostgreSQL database integration

---

## 🛠️ Tech Stack

### Frontend
- React
- Vite
- CSS3
- Axios

### Backend
- Node.js
- Express.js

### Database
- PostgreSQL

### Tools
- Git
- GitHub
- Render (Backend Deployment)
- Vercel (Frontend Deployment)

---

## 📂 Project Structure

```
OrderAhead/
│
├── backend/
│   ├── config/
│   ├── controllers/
│   ├── middleware/
│   ├── routes/
│   ├── package.json
│   └── server.js
│
├── frontend/
│   ├── src/
│   ├── public/
│   ├── package.json
│   └── vite.config.js
│
└── README.md
```

---

## ⚙️ Installation

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/OrderAhead.git
```

### 2. Backend Setup

```bash
cd backend
npm install
```

Create a `.env` file inside `backend`:

```env
DB_USER=your_database_user
DB_HOST=your_database_host
DB_NAME=your_database_name
DB_PASSWORD=your_database_password
DB_PORT=5432
```

Start the backend:

```bash
npm start
```

---

### 3. Frontend Setup

```bash
cd frontend
npm install
npm run dev
```

---

## 📸 Screenshots

### Home

![Home](./frontend/public/screenshots/home.png)

### Menu

![Menu](./frontend/public/screenshots/menu.png)

### Cart

![Cart](./frontend/public/screenshots/cart.png)

---

## 📌 Future Improvements

- User Authentication
- Order History
- Payment Gateway
- Admin Dashboard
- Live Order Tracking
- Favorite Items
- Reviews & Ratings

---

## 👨‍💻 Author

**Your Name**

GitHub: https://github.com/kpal22
