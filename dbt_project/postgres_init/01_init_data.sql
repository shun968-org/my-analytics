-- スキーマ作成（analytics_dbで実行）
CREATE SCHEMA IF NOT EXISTS raw;

-- テーブル作成
CREATE TABLE raw.orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    status VARCHAR(50),
    amount DECIMAL(10, 2)
);

CREATE TABLE raw.users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    country VARCHAR(50)
);

-- サンプルデータ投入
INSERT INTO raw.orders VALUES
(1, 101, '2025-12-01', 'completed', 1500.00),
(2, 102, '2025-12-01', 'completed', 2500.00),
(3, 101, '2025-12-02', 'completed', 1200.00),
(4, 103, '2025-12-03', 'returned', 3000.00),
(5, 102, '2025-12-04', 'completed', 800.00);

INSERT INTO raw.users VALUES
(101, '田中 太郎', 'Japan'),
(102, 'John Doe', 'USA'),
(103, '佐藤 次郎', 'Japan');
