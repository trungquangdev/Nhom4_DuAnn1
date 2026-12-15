
USE Nhom4_DuAnn1;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- =============================================
    -- 1. XÓA TOÀN BỘ DỮ LIỆU CŨ
    -- =============================================

    DELETE FROM order_items;
    DELETE FROM customer_orders;
    DELETE FROM product_sizes;
    DELETE FROM products;
    DELETE FROM accounts;
    DELETE FROM brands;
    DELETE FROM categories;

    -- =============================================
    -- 2. RESET IDENTITY VỀ 0
    -- ID tiếp theo sẽ bắt đầu từ 1
    -- =============================================

    DBCC CHECKIDENT ('dbo.order_items', RESEED, 0);
    DBCC CHECKIDENT ('dbo.customer_orders', RESEED, 0);
    DBCC CHECKIDENT ('dbo.product_sizes', RESEED, 0);
    DBCC CHECKIDENT ('dbo.products', RESEED, 0);
    DBCC CHECKIDENT ('dbo.accounts', RESEED, 0);
    DBCC CHECKIDENT ('dbo.brands', RESEED, 0);
    DBCC CHECKIDENT ('dbo.categories', RESEED, 0);

    -- =============================================
    -- 3. THÊM THƯƠNG HIỆU
    -- =============================================

    INSERT INTO brands (name)
    VALUES
        (N'Nike'),
        (N'Adidas'),
        (N'New Balance'),
        (N'Converse'),
        (N'Puma'),
        (N'Vans');

    -- =============================================
    -- 4. THÊM DANH MỤC
    -- =============================================

    INSERT INTO categories (name)
    VALUES
        (N'Giày Sneaker'),
        (N'Giày chạy bộ'),
        (N'Giày Casual');

    -- =============================================
    -- 5. THÊM SẢN PHẨM
    -- =============================================

    INSERT INTO products
    (name, brand_id, category_id, price, image_url, description, featured)
    VALUES
    (
        N'Nike Air Force 1 ''07', 1, 1, 2590000,
        N'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900',
        N'Thiết kế kinh điển, dễ phối đồ hằng ngày. Thân giày bền, đế êm và chắc chắn.',
        1
    ),
    (
        N'Adidas Ultraboost Light', 2, 2, 3290000,
        N'https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=900',
        N'Giày chạy bộ nhẹ, hỗ trợ bước chạy và mang lại cảm giác thoải mái.',
        1
    ),
    (
        N'New Balance 530', 3, 1, 2450000,
        N'https://images.unsplash.com/photo-1539185441755-769473a23570?w=900',
        N'Phong cách retro hiện đại, phù hợp đi học, đi làm và dạo phố.',
        1
    ),
    (
        N'Converse Chuck Taylor', 4, 3, 1390000,
        N'https://images.unsplash.com/photo-1495555961986-6d4c1ecb7be3?w=900',
        N'Mẫu giày cổ điển dễ phối cùng nhiều phong cách thời trang.',
        0
    ),
    (
        N'Puma RS-X', 5, 1, 2190000,
        N'https://images.unsplash.com/photo-1552346154-21d32810aba3?w=900',
        N'Kiểu dáng thể thao nổi bật, đệm êm và phong cách năng động.',
        0
    ),
    (
        N'Vans Old Skool', 6, 3, 1650000,
        N'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=900',
        N'Phong cách skate đặc trưng, đơn giản và bền bỉ.',
        0
    );

    -- =============================================
    -- 6. THÊM KÍCH CỠ VÀ TỒN KHO
    -- =============================================

    INSERT INTO product_sizes (product_id, size, stock)
    VALUES
        -- Nike Air Force 1
        (1, 38, 5),
        (1, 39, 5),
        (1, 40, 5),
        (1, 41, 5),
        (1, 42, 5),
        (1, 43, 3),
        (1, 44, 2),

        -- Adidas Ultraboost Light
        (2, 39, 4),
        (2, 40, 4),
        (2, 41, 3),
        (2, 42, 3),
        (2, 43, 3),
        (2, 44, 3),

        -- New Balance 530
        (3, 38, 3),
        (3, 39, 3),
        (3, 40, 3),
        (3, 41, 3),
        (3, 42, 3),
        (3, 43, 3),

        -- Converse Chuck Taylor
        (4, 36, 4),
        (4, 37, 4),
        (4, 38, 4),
        (4, 39, 4),
        (4, 40, 3),
        (4, 41, 3),
        (4, 42, 3),

        -- Puma RS-X
        (5, 39, 3),
        (5, 40, 3),
        (5, 41, 3),
        (5, 42, 3),
        (5, 43, 2),

        -- Vans Old Skool
        (6, 37, 4),
        (6, 38, 4),
        (6, 39, 4),
        (6, 40, 3),
        (6, 41, 3),
        (6, 42, 2),
        (6, 43, 2);

    COMMIT TRANSACTION;

    PRINT N'LÀM MỚI DATABASE THÀNH CÔNG!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT N'LÀM MỚI DATABASE THẤT BẠI!';
    PRINT ERROR_MESSAGE();

    THROW;

END CATCH;
GO
