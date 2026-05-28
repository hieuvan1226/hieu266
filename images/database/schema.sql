-- =============================================================
-- Happy Kitchen - Database Schema (MySQL 8.0+)
-- Cửa hàng đồ gia dụng / Tổng Kho Bếp Giá Tốt
-- =============================================================

DROP DATABASE IF EXISTS happy_kitchen;
CREATE DATABASE happy_kitchen
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE happy_kitchen;

-- -------------------------------------------------------------
-- Bảng danh mục sản phẩm
-- -------------------------------------------------------------
CREATE TABLE categories (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  slug          VARCHAR(100) NOT NULL UNIQUE,
  name          VARCHAR(150) NOT NULL,
  display_order INT          NOT NULL DEFAULT 0,
  created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Bảng thương hiệu
-- -------------------------------------------------------------
CREATE TABLE brands (
  id     INT AUTO_INCREMENT PRIMARY KEY,
  name   VARCHAR(150) NOT NULL UNIQUE,
  origin VARCHAR(100) DEFAULT NULL
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Bảng sản phẩm
-- -------------------------------------------------------------
CREATE TABLE products (
  id            VARCHAR(80)    NOT NULL PRIMARY KEY,
  sku           VARCHAR(80)    NOT NULL UNIQUE,
  name          VARCHAR(255)   NOT NULL,
  category_id   INT            NOT NULL,
  brand_id      INT            NOT NULL,
  description   TEXT,
  status        VARCHAR(50)    NOT NULL DEFAULT 'Còn hàng',
  old_price     DECIMAL(12,0)  NOT NULL DEFAULT 0,
  price         DECIMAL(12,0)  NOT NULL DEFAULT 0,
  sale_percent  TINYINT        NOT NULL DEFAULT 0,
  main_image    VARCHAR(255)   NOT NULL DEFAULT 'images/products/placeholder.svg',
  is_featured   TINYINT(1)     NOT NULL DEFAULT 0,
  stock         INT            NOT NULL DEFAULT 100,
  views         INT            NOT NULL DEFAULT 0,
  created_at    TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories(id),
  CONSTRAINT fk_products_brand    FOREIGN KEY (brand_id)    REFERENCES brands(id),
  INDEX idx_products_category (category_id),
  INDEX idx_products_brand    (brand_id),
  INDEX idx_products_featured (is_featured),
  FULLTEXT KEY ft_products_search (name, description)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Ảnh phụ của sản phẩm (gallery)
-- -------------------------------------------------------------
CREATE TABLE product_images (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  product_id   VARCHAR(80)  NOT NULL,
  image_url    VARCHAR(255) NOT NULL,
  display_order INT         NOT NULL DEFAULT 0,
  CONSTRAINT fk_images_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  INDEX idx_images_product (product_id)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tính năng nổi bật của sản phẩm
-- -------------------------------------------------------------
CREATE TABLE product_features (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  product_id  VARCHAR(80)  NOT NULL,
  feature     VARCHAR(255) NOT NULL,
  CONSTRAINT fk_features_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  INDEX idx_features_product (product_id)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Thông số kỹ thuật của sản phẩm (key/value)
-- -------------------------------------------------------------
CREATE TABLE product_specs (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  product_id  VARCHAR(80)  NOT NULL,
  spec_key    VARCHAR(120) NOT NULL,
  spec_value  VARCHAR(255) NOT NULL,
  CONSTRAINT fk_specs_product FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  INDEX idx_specs_product (product_id)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Tin tức
-- -------------------------------------------------------------
CREATE TABLE news (
  id          VARCHAR(80)  NOT NULL PRIMARY KEY,
  title       VARCHAR(255) NOT NULL,
  category    VARCHAR(120) NOT NULL,
  excerpt     TEXT,
  content     LONGTEXT,
  thumbnail   VARCHAR(255) DEFAULT NULL,
  published_at DATE        NOT NULL,
  created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_news_published (published_at)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Đơn hàng
-- -------------------------------------------------------------
CREATE TABLE orders (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  order_code      VARCHAR(40)   NOT NULL UNIQUE,
  customer_name   VARCHAR(150)  NOT NULL,
  customer_email  VARCHAR(150)  NOT NULL,
  customer_phone  VARCHAR(40)   NOT NULL,
  customer_address TEXT         NOT NULL,
  payment_method  VARCHAR(80)   NOT NULL DEFAULT 'Chuyển khoản',
  note            TEXT,
  status          ENUM('pending','confirmed','shipping','done','cancelled')
                    NOT NULL DEFAULT 'pending',
  total_amount    DECIMAL(14,0) NOT NULL DEFAULT 0,
  created_at      TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_orders_status  (status),
  INDEX idx_orders_created (created_at)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Chi tiết đơn hàng
-- -------------------------------------------------------------
CREATE TABLE order_items (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  order_id    INT           NOT NULL,
  product_id  VARCHAR(80)   NOT NULL,
  product_name VARCHAR(255) NOT NULL,
  unit_price  DECIMAL(12,0) NOT NULL,
  quantity    INT           NOT NULL,
  subtotal    DECIMAL(14,0) NOT NULL,
  CONSTRAINT fk_items_order   FOREIGN KEY (order_id)   REFERENCES orders(id) ON DELETE CASCADE,
  CONSTRAINT fk_items_product FOREIGN KEY (product_id) REFERENCES products(id),
  INDEX idx_items_order (order_id)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Liên hệ từ khách hàng
-- -------------------------------------------------------------
CREATE TABLE contacts (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(150) NOT NULL,
  email      VARCHAR(150) NOT NULL,
  message    TEXT         NOT NULL,
  is_handled TINYINT(1)   NOT NULL DEFAULT 0,
  created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_contacts_handled (is_handled)
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- Người dùng quản trị (đơn giản, chuẩn bị cho mở rộng)
-- -------------------------------------------------------------
CREATE TABLE admin_users (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  username      VARCHAR(80)  NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  full_name     VARCHAR(150) DEFAULT NULL,
  role          ENUM('admin','staff') NOT NULL DEFAULT 'admin',
  created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- -------------------------------------------------------------
-- View tổng hợp sản phẩm để truy vấn nhanh
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW v_products AS
SELECT
  p.id,
  p.sku,
  p.name,
  c.slug      AS category,
  c.name      AS category_name,
  b.name      AS brand,
  b.origin    AS origin,
  p.description,
  p.status,
  p.old_price AS oldPrice,
  p.price,
  p.sale_percent AS sale,
  p.main_image  AS image,
  p.is_featured,
  p.stock,
  p.created_at,
  p.updated_at
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN brands     b ON b.id = p.brand_id;
