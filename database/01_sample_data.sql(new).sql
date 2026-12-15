IF
DB_ID(N'Nhom4_DuAnn1') IS NULL
    CREATE
DATABASE Nhom4_DuAnn1;
GO

USE Nhom4_DuAnn1;
GO

-- Xóa bảng cũ theo thứ tự khóa ngoại
IF OBJECT_ID('dbo.order_items', 'U') IS NOT NULL
DROP TABLE dbo.order_items;
IF
OBJECT_ID('dbo.customer_orders', 'U') IS NOT NULL
DROP TABLE dbo.customer_orders;
IF
OBJECT_ID('dbo.product_sizes', 'U') IS NOT NULL
DROP TABLE dbo.product_sizes;
IF
OBJECT_ID('dbo.products', 'U') IS NOT NULL
DROP TABLE dbo.products;
IF
OBJECT_ID('dbo.accounts', 'U') IS NOT NULL
DROP TABLE dbo.accounts;
IF
OBJECT_ID('dbo.brands', 'U') IS NOT NULL
DROP TABLE dbo.brands;
IF
OBJECT_ID('dbo.categories', 'U') IS NOT NULL
DROP TABLE dbo.categories;
GO

-- 1. Bảng thương hiệu
CREATE TABLE brands
(
    id   BIGINT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL UNIQUE
);

-- 2. Bảng danh mục
CREATE TABLE categories
(
    id   BIGINT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL UNIQUE
);

-- 3. Bảng sản phẩm
CREATE TABLE products
(
    id          BIGINT IDENTITY(1,1) PRIMARY KEY,
    name        NVARCHAR(200) NOT NULL,
    brand_id    BIGINT         NOT NULL,
    category_id BIGINT         NOT NULL,
    price       DECIMAL(18, 2) NOT NULL,
    image_url   NVARCHAR(1000),
    description NVARCHAR(MAX),
    featured    BIT            NOT NULL DEFAULT 0,
    created_at  DATETIME2      NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT fk_products_brands
        FOREIGN KEY (brand_id) REFERENCES brands (id),

    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id) REFERENCES categories (id)
);


-- Bảng kích thước
CREATE TABLE sizes
(
    id   BIGINT IDENTITY(1,1) PRIMARY KEY,
    size INT NOT NULL UNIQUE
);

-- Bảng trung gian sản phẩm - kích thước
CREATE TABLE product_sizes
(
    id         BIGINT IDENTITY(1,1) PRIMARY KEY,
    product_id BIGINT NOT NULL,
    size_id    BIGINT NOT NULL,
    stock      INT    NOT NULL DEFAULT 0,

    CONSTRAINT fk_product_sizes_products
        FOREIGN KEY (product_id) REFERENCES products (id),

    CONSTRAINT fk_product_sizes_sizes
        FOREIGN KEY (size_id) REFERENCES sizes (id),

    CONSTRAINT uq_product_size
        UNIQUE (product_id, size_id)
);


-- 5. Bảng tài khoản
CREATE TABLE accounts
(
    id         BIGINT IDENTITY(1,1) PRIMARY KEY,
    full_name  NVARCHAR(150) NOT NULL,
    username   NVARCHAR(100) NOT NULL UNIQUE,
    email      NVARCHAR(200) NOT NULL UNIQUE,
    password   NVARCHAR(200) NOT NULL,
    role       NVARCHAR(20) NOT NULL DEFAULT 'USER',
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

-- 6. Bảng đơn hàng
CREATE TABLE customer_orders
(
    id            BIGINT IDENTITY(1,1) PRIMARY KEY,
    account_id    BIGINT         NOT NULL,
    receiver_name NVARCHAR(150) NOT NULL,
    phone         NVARCHAR(30) NOT NULL,
    address       NVARCHAR(500) NOT NULL,
    note          NVARCHAR(1000),
    total         DECIMAL(18, 2) NOT NULL,
    status        NVARCHAR(40) NOT NULL DEFAULT N'Đang xử lý',
    created_at    DATETIME2      NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT fk_orders_accounts
        FOREIGN KEY (account_id) REFERENCES accounts (id)
);

-- 7. Bảng chi tiết đơn hàng
CREATE TABLE order_items
(
    id           BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_id     BIGINT         NOT NULL,
    product_id   BIGINT         NOT NULL,
    product_name NVARCHAR(200) NOT NULL,
    size         INT            NOT NULL,
    quantity     INT            NOT NULL,
    price        DECIMAL(18, 2) NOT NULL,

    CONSTRAINT fk_items_orders
        FOREIGN KEY (order_id) REFERENCES customer_orders (id),

    CONSTRAINT fk_items_products
        FOREIGN KEY (product_id) REFERENCES products (id)
);
GO
