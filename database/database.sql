/* ---------------------------------------------------------
   HUDA MARKET – DATABASE SETUP SCRIPT (MySQL)
   This script:
     1) Creates the database huda_market
     2) Creates all tables used by the web app
     3) Inserts sample categories and products
   --------------------------------------------------------- */

/* 1. CREATE DATABASE (run only once) */
CREATE DATABASE IF NOT EXISTS huda_market
  CHARACTER SET utf8mb4           -- support Arabic later if you want
  COLLATE utf8mb4_unicode_ci;

USE huda_market;   -- select this database for the rest of the script

/* ---------------------------------------------------------
   2. USERS TABLE
   Stores all registered users (admin + customers).
   Password will be stored as a BCrypt hash later.
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,         -- unique id for each user
    username VARCHAR(50) NOT NULL UNIQUE,      -- login name (e.g., 'ali')
    email VARCHAR(100) NOT NULL UNIQUE,        -- email address
    password_hash VARCHAR(100) NOT NULL,       -- BCrypt hash of the password
    role VARCHAR(20) NOT NULL,                 -- 'ADMIN' or 'CUSTOMER'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/* NOTE:
   We are NOT inserting sample users here yet.
   Later, when we implement registration with BCrypt in Java,
   we will create:
     - admin@hudamarket.com (role ADMIN)
     - ali, fatima, omar (role CUSTOMER)
   So the database will always contain hashed passwords only.
*/

/* ---------------------------------------------------------
   3. CATEGORIES TABLE
   Main categories for dropdown (Prayer, Clothing, etc.).
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,               -- display name (e.g., 'Prayer')
    slug VARCHAR(100) NOT NULL UNIQUE,        -- used in URLs (e.g., 'prayer')
    description TEXT                          -- optional longer description
);

/* Insert Huda Market categories */
/* We insert 4 main categories, each one can contain many products. */
INSERT INTO categories (name, slug, description) VALUES
  ('Prayer', 'prayer',
   'Prayer mats and accessories for Salah.'),
  ('Clothing', 'clothing',
   'Modest clothing such as thobes and abayas.'),
  ('Quran & Hadith', 'quran-hadith',
   'Mushaf, Quran stands, covers, tafseer and hadith/zikr books.'),
  ('Cosmetics & Essentials', 'cosmetics',
   'Perfumes, miswak, tasbeeh, and halal food items.');

/* ---------------------------------------------------------
   4. PRODUCTS TABLE
   Each row is a product in Huda Market.
   category_id refers to categories.id.
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,               -- product name
    slug VARCHAR(150) NOT NULL UNIQUE,        -- URL-friendly name
    short_description VARCHAR(255) NOT NULL,  -- short text shown in cards
    description TEXT,                         -- longer description (optional)
    price DECIMAL(10,2) NOT NULL,            -- price in AED
    stock_qty INT NOT NULL,                  -- how many items in stock
    image VARCHAR(150),                      -- image filename (e.g., 'prayermat1.jpg')
    is_active BOOLEAN NOT NULL DEFAULT TRUE, -- if false, hide product from store
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(id)
);

/* Insert sample products.
   IMPORTANT:
   category_id values below assume the insert order:
     1 -> Prayer
     2 -> Clothing
     3 -> Quran & Hadith
     4 -> Cosmetics & Essentials
*/

INSERT INTO products
  (category_id, name, slug, short_description, description,
   price, stock_qty, image)
VALUES
  /* --- PRAYER CATEGORY (id = 1) --- */
  (1,
   'Premium Prayer Mat – Gold Pattern',
   'premium-prayer-mat-gold',
   'Soft woven prayer mat with elegant golden pattern.',
   'A premium quality prayer mat with a soft finish and golden geometric design. Ideal as a gift or for daily Salah.',
   95.00, 20, 'prayermat1.jpg'),

  /* --- CLOTHING CATEGORY (id = 2) --- */
  (2,
   'Blue Jilbab / Abaya',
   'blue-jilbab-abaya',
   'Modest one-piece jilbab in soft blue fabric.',
   'A loose-fitting jilbab/abaya in a beautiful blue tone, providing full coverage and comfortable movement.',
   180.00, 12, 'abaya1.jpg'),

  (2,
   'Classic White Thobe',
   'classic-white-thobe',
   'Traditional white men''s thobe, lightweight and breathable.',
   'A classic white thobe made from lightweight fabric suitable for Gulf climates, perfect for masjid and daily wear.',
   150.00, 15, 'thobe1.jpg'),

  /* --- QURAN & HADITH CATEGORY (id = 3) --- */
  (3,
   'Noble Quran Mushaf – Black & Gold',
   'noble-quran-mushaf-black-gold',
   'High-quality Mushaf with detailed golden cover design.',
   'A beautifully printed Mushaf with clear Arabic script and a black cover highlighted by intricate golden decoration.',
   70.00, 25, 'mushaf1.jpg'),

  (3,
   'Fortress of the Muslim – Pocket Size',
   'fortress-of-the-muslim-pocket',
   'Hisn al-Muslim supplication collection in compact size.',
   'A pocket-size edition of Hisn al-Muslim, containing authentic daily duas and adhkar from Quran and Sunnah.',
   25.00, 40, 'zikrbook1.jpg'),

  (3,
   'Children''s Islamic Stories Set',
   'childrens-islamic-stories-set',
   'Colorful storybooks introducing Islamic values for kids.',
   'A set of illustrated storybooks that teach children about prophets, good manners, and Islamic values in a fun way.',
   60.00, 15, 'kidsbook1.jpg'),

  (3,
   'Carved Wooden Quran Stand',
   'carved-wooden-quran-stand',
   'Folding wooden rehal with traditional carvings.',
   'A high-quality wooden Quran stand (rehal) with beautiful carvings, foldable for easy storage.',
   85.00, 10, 'quranstand1.jpg'),

  /* --- COSMETICS & ESSENTIALS CATEGORY (id = 4) --- */
  (4,
   'Natural Miswak Sticks – Pack of 10',
   'natural-miswak-pack-10',
   'Fresh miswak sticks for daily oral hygiene.',
   'Pack of 10 high-quality miswak sticks, recommended for Sunnah-based oral care.',
   30.00, 50, 'miswak1.jpg'),

  (4,
   'Empty Glass Perfume Bottles – Set of 2',
   'empty-glass-perfume-bottles-2',
   'Frosted glass bottles ready for your favorite attar.',
   'Two frosted glass perfume bottles with spray tops, perfect for filling with non-alcoholic attar.',
   45.00, 30, 'perfumes1.jpg'),

  (4,
   'Stone Tasbeeh – 99 Beads',
   'stone-tasbeeh-99-beads',
   'Hand-crafted tasbeeh with smooth stone beads and tassel.',
   'A 99-bead tasbeeh made from polished stone, finished with a decorative tassel.',
   40.00, 35, 'tasbeeha1.jpg'),

  (4,
   'Ajwa Dates – 500g Box',
   'ajwa-dates-500g',
   'Premium Ajwa dates sourced from Madinah.',
   '500g box of premium Ajwa dates, soft and rich in flavor, perfect for gifting and Iftar.',
   55.00, 20, 'dates1.jpg');

/* ---------------------------------------------------------
   5. ORDERS TABLE
   One order per successful checkout.
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,                        -- who placed the order
    total_amount DECIMAL(10,2) NOT NULL,         -- total price of the order
    status VARCHAR(20) NOT NULL DEFAULT 'PLACED',-- PLACED / PROCESSING / SHIPPED / DELIVERED / CANCELLED
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_user
        FOREIGN KEY (user_id) REFERENCES users(id)
);

/* ---------------------------------------------------------
   6. ORDER_ITEMS TABLE
   Each product line inside an order.
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,   -- price at the moment of purchase
    quantity INT NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(id)
);

/* We will insert sample orders later from the Java application
   after we implement users and checkout. For now the tables
   are ready and empty. */

/* ---------------------------------------------------------
   7. REVIEWS TABLE
   Stores customer comments about the WEBSITE (not about individual products).
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,                -- who wrote the review
    comment TEXT NOT NULL,              -- comment content
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id) REFERENCES users(id)
);

/* ---------------------------------------------------------
   8. CONTACT_MESSAGES TABLE
   Stores messages sent from the Contact Us page.
   --------------------------------------------------------- */
CREATE TABLE IF NOT EXISTS contact_messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,         -- visitor name
    email VARCHAR(100) NOT NULL,        -- visitor email
    message TEXT NOT NULL,              -- message body
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/* ---------------------------------------------------------
   END OF SCRIPT
   At this point:
   - Database huda_market exists
   - Tables users, categories, products, orders, order_items, reviews,
     contact_messages exist
   - Categories and sample products are filled
   - Other tables are empty and ready to be used by the web app
   --------------------------------------------------------- */
