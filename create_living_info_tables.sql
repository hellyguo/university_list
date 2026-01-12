-- 添加生活信息相关表

-- 城市生活成本表
CREATE TABLE IF NOT EXISTS city_living_cost (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    city TEXT NOT NULL UNIQUE, -- 城市名称
    province TEXT NOT NULL, -- 省份
    cost_level TEXT, -- 生活成本等级：低、中低、中、中高、高
    avg_rent REAL, -- 平均租金（元/月）
    avg_meal REAL, -- 平均餐费（元/餐）
    monthly_expense REAL, -- 月均生活费（元）
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 学校住宿条件表
CREATE TABLE IF NOT EXISTS accommodation (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL, -- 关联大学ID
    dorm_type TEXT, -- 宿舍类型：4人间、6人间、8人间等
    has_air_conditioning INTEGER DEFAULT 0, -- 是否有空调 (0=否, 1=是)
    has_bathroom INTEGER DEFAULT 0, -- 是否有独立卫生间 (0=否, 1=是)
    has_balcony INTEGER DEFAULT 0, -- 是否有阳台 (0=否, 1=是)
    has_water_heater INTEGER DEFAULT 0, -- 是否有热水器 (0=否, 1=是)
    has_washing_machine INTEGER DEFAULT 0, -- 是否有洗衣机 (0=否, 1=是)
    has_elevator INTEGER DEFAULT 0, -- 宿舍楼是否有电梯 (0=否, 1=是)
    has_wifi INTEGER DEFAULT 0, -- 是否有WiFi (0=否, 1=是)
    floor_type TEXT, -- 地板类型：瓷砖、木地板、水泥地
    bed_type TEXT, -- 床铺类型：上床下桌、上下铺
    area REAL, -- 宿舍面积（平方米）
    cost_per_year REAL, -- 年住宿费（元）
    notes TEXT, -- 补充说明
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_accommodation_university ON accommodation(university_id);
CREATE INDEX IF NOT EXISTS idx_city_cost ON city_living_cost(city);
