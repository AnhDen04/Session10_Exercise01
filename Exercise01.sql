CREATE TABLE products
(
    id            BIGSERIAL PRIMARY KEY,
    name          VARCHAR(150)   NOT NULL,
    price         NUMERIC(10, 2) NOT NULL,
    last_modified TIMESTAMP DEFAULT NOW()
);
-- Viết Function
CREATE OR REPLACE FUNCTION update_last_modified()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    NEW.last_modified := NOW();
    RETURN NEW;
END;
$$;

--Tạo trigger
CREATE TRIGGER trg_update_last_modified
    BEFORE UPDATE
    ON products
    FOR EACH ROW
EXECUTE FUNCTION update_last_modified();

--Chèn dữ liệu mẫu
INSERT INTO products (name, price)
VALUES ('Laptop Dell', 20000000);

--Thử UPDATE giá sản phẩm
UPDATE products
SET price = 21000000
WHERE name = 'Laptop Dell';

-- Kiểm tra lại xem last_modified có tự đổi sang thời gian mới không
SELECT * FROM products;