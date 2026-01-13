PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE city_living_cost (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    city TEXT NOT NULL UNIQUE, -- 城市名称
    province TEXT NOT NULL, -- 省份
    cost_level TEXT, -- 生活成本等级：低、中低、中、中高、高
    avg_rent REAL, -- 平均租金（元/月）
    avg_meal REAL, -- 平均餐费（元/餐）
    monthly_expense REAL, -- 月均生活费（元）
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO city_living_cost VALUES(1,'杭州','浙江','中高',3200.0,30.0,2800.0,'2026-01-12 08:33:00');
INSERT INTO city_living_cost VALUES(2,'北京','北京','高',4500.0,35.0,3500.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(3,'上海','上海','高',4800.0,38.0,3800.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(4,'南京','江苏','中高',3000.0,28.0,2600.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(5,'广州','广东','高',3800.0,32.0,3200.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(6,'深圳','广东','高',4000.0,35.0,3400.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(7,'福州','福建','中',2100.0,24.0,2200.0,'2026-01-12 08:36:54');
INSERT INTO city_living_cost VALUES(8,'厦门','福建','中高',2800.0,28.0,2600.0,'2026-01-12 08:36:54');
COMMIT;
