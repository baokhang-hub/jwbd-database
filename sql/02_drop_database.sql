-- 1. Tạo một CSDL nháp để luyện tập
CREATE DATABASE IF NOT EXISTS demo_drop;
SHOW DATABASES;          -- thấy demo_drop trong danh sách

-- 2. Xoá CSDL nháp
DROP DATABASE IF EXISTS demo_drop;

-- 3. Kiểm tra lại
SHOW DATABASES;          -- demo_drop đã biến mất