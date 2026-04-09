# 🍕 FoodRush — Full-Stack Food Delivery System

A complete food delivery web app built with **Node.js + Express**, **MySQL**, and vanilla **HTML/CSS/JS**.

---

## 📁 Project Structure

```
food-delivery-system/
├── backend/
│   ├── server.js          # Main Express server
│   ├── db.js              # MySQL connection pool
│   ├── .env               # Environment variables
│   ├── package.json
│   └── routes/
│       ├── customers.js
│       ├── restaurants.js
│       ├── orders.js
│       ├── delivery.js
│       └── reviews.js
├── frontend/
│   ├── index.html         # Restaurant listing (Home)
│   ├── menu.html          # Restaurant menu + cart
│   ├── checkout.html      # Place order
│   ├── tracking.html      # Order tracking
│   ├── admin.html         # Admin dashboard
│   ├── css/style.css
│   └── js/
│       ├── app.js         # Global utilities + restaurant listing
│       ├── cart.js        # Menu + cart logic
│       ├── checkout.js    # Checkout + order placement
│       ├── tracking.js    # Order tracking
│       └── admin.js       # Admin dashboard
└── database/
    ├── schema.sql         # Database schema
    └── seed.sql           # Sample data
```

---

## ⚙️ Prerequisites

- [Node.js](https://nodejs.org/) v16 or higher
- [MySQL](https://dev.mysql.com/downloads/) v8 or higher
- A MySQL client (MySQL Workbench, MySQL Shell, or terminal)

---

## 🚀 Setup Instructions

### Step 1 — Set Up the Database

Open your MySQL client and run:

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p < database/seed.sql
```

Or in **MySQL Workbench**: File → Open SQL Script → run `schema.sql`, then `seed.sql`.

This creates the `food_delivery` database with all tables and sample data.

---

### Step 2 — Configure Environment Variables

Navigate to the `backend/` folder and edit the `.env` file:

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password_here
DB_NAME=food_delivery
PORT=5000
```

> 💡 If your MySQL root has no password, leave `DB_PASSWORD=` blank.

---

### Step 3 — Install Backend Dependencies

```bash
cd backend
npm install
```

---

### Step 4 — Start the Backend Server

```bash
npm start
```

You should see:
```
✅ MySQL connected successfully
🚀 Server running at http://localhost:5000
```

Test the API: http://localhost:5000/api/health

---

### Step 5 — Open the Frontend

Just open the HTML files in your browser. Since the frontend is plain HTML/CSS/JS, no build step is needed.

**Option A — File System (easiest):**
Open `frontend/index.html` directly in your browser.

**Option B — Serve with a simple HTTP server** (recommended to avoid CORS issues):
```bash
cd frontend
npx serve .
# Or: python -m http.server 3000
```
Then visit: http://localhost:3000

---

## 🌐 Pages

| Page | URL | Description |
|------|-----|-------------|
| Home | `index.html` | Browse all open restaurants |
| Menu | `menu.html?restaurant=1` | View menu, add to cart |
| Checkout | `checkout.html` | Fill details, place order |
| Tracking | `tracking.html?order=1` | Track order status |
| Admin | `admin.html` | Password: `admin123` |

---

## 🔌 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/customers/register` | Register a customer |
| GET | `/api/customers/:id/orders` | Customer order history |
| GET | `/api/restaurants` | List open restaurants |
| GET | `/api/restaurants/all` | List ALL restaurants (admin) |
| GET | `/api/restaurants/:id/menu` | Get menu grouped by category |
| PATCH | `/api/restaurants/:id/toggle` | Toggle open/closed |
| POST | `/api/orders` | Place a new order |
| GET | `/api/orders/all` | All orders (admin) |
| GET | `/api/orders/:id` | Full order details |
| PATCH | `/api/orders/:id/status` | Update order status |
| GET | `/api/orders/:id/tracking` | Order tracking history |
| PATCH | `/api/orders/:id/assign-delivery` | Assign delivery person |
| GET | `/api/delivery-persons/available` | Available delivery persons |
| GET | `/api/delivery-persons/all` | All delivery persons |
| PATCH | `/api/delivery-persons/:id/toggle` | Toggle availability |
| POST | `/api/reviews` | Submit a review |

---

## 🧪 Sample Data (from seed.sql)

**Restaurants:**
- Spice Garden (Indian) — Rating 4.5
- Dragon Palace (Chinese) — Rating 4.2
- La Bella Italia (Italian) — Rating 4.7

**Customers:**
- Rahul Sharma (customer ID: 1)
- Priya Patel (customer ID: 2)

**Orders:**
- Order #1: Delivered ✅ (with full tracking history)
- Order #2: Just placed 🕐

> Track order #1 to see the full tracking timeline!

---

## 🔐 Admin Dashboard

- URL: `admin.html`
- Password: `admin123`
- Features:
  - **Overview**: stats for total orders, deliveries, drivers, restaurants
  - **Orders**: update status inline
  - **Delivery Persons**: toggle availability, assign to orders
  - **Restaurants**: toggle open/closed

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Backend | Node.js, Express.js |
| Database | MySQL 8 with mysql2 |
| Frontend | Vanilla HTML5, CSS3, JavaScript |
| Design | Custom dark theme, Google Fonts (Outfit) |

---

## 📝 Notes

- All DB queries use **parameterized statements** to prevent SQL injection
- Backend uses **transactions** for order placement to ensure atomicity
- Cart data is persisted in **localStorage**
- The frontend communicates with the backend via **fetch()** API calls
