-- ====================================
-- 大学历史数据库 - SQLite 建表脚本
-- ====================================

-- ====================================
-- 1. 大学基础信息表
-- ====================================
CREATE TABLE IF NOT EXISTS universities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL, -- 大学名称
    is_985 INTEGER DEFAULT 0, -- 是否为985工程大学 (0=否, 1=是)
    is_211 INTEGER DEFAULT 0, -- 是否为211工程大学 (0=否, 1=是)
    province TEXT, -- 所在省份
    city TEXT, -- 所在城市
    founded_year INTEGER, -- 建校年份
    website TEXT -- 官网地址
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_universities_name ON universities(name);
CREATE INDEX IF NOT EXISTS idx_universities_province ON universities(province);
CREATE INDEX IF NOT EXISTS idx_universities_985 ON universities(is_985);
CREATE INDEX IF NOT EXISTS idx_universities_211 ON universities(is_211);

-- ====================================
-- 2. 历史沿革表
-- ====================================
CREATE TABLE IF NOT EXISTS university_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL, -- 关联大学ID
    event_year INTEGER NOT NULL, -- 事件发生年份
    event_type TEXT, -- 事件类型：更名、合并、迁址、隶属变更等
    event_description TEXT, -- 事件详细描述
    old_name TEXT, -- 原名称
    new_name TEXT, -- 新名称
    before_ministry TEXT, -- 变更前隶属部委
    after_ministry TEXT, -- 变更后隶属部委
    before_location TEXT, -- 变更前所在地
    after_location TEXT, -- 变更后所在地,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_history_university ON university_history(university_id);
CREATE INDEX IF NOT EXISTS idx_history_year ON university_history(event_year);

-- ====================================
-- 3. 部委直属历史表
-- ====================================
CREATE TABLE IF NOT EXISTS ministry_affiliation_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL, -- 关联大学ID
    ministry_name TEXT NOT NULL, -- 部委名称
    affiliation_type TEXT, -- 隶属类型：直属、共建
    start_date TEXT, -- 开始时间 (YYYY-MM-DD)
    end_date TEXT, -- 结束时间 (YYYY-MM-DD)
    notes TEXT, -- 备注说明
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_ministry_university ON ministry_affiliation_history(university_id);

-- ====================================
-- 4. 优势专业表
-- ====================================
CREATE TABLE IF NOT EXISTS advantage_majors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL, -- 关联大学ID
    major_name TEXT NOT NULL, -- 专业名称
    major_code TEXT, -- 专业代码
    major_level TEXT, -- 专业等级：国家级重点、省部级重点、特色专业等
    discipline_category TEXT, -- 学科门类：理学、工学、医学等
    evaluation_ranking TEXT, -- 评估排名
    notes TEXT, -- 补充说明
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_majors_university ON advantage_majors(university_id);
CREATE INDEX IF NOT EXISTS idx_majors_level ON advantage_majors(major_level);

-- ====================================
-- 5. 优势专业历史表
-- ====================================
CREATE TABLE IF NOT EXISTS advantage_majors_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL, -- 关联大学ID
    major_id INTEGER, -- 关联优势专业ID
    event_year INTEGER NOT NULL, -- 事件发生年份
    event_type TEXT, -- 事件类型：新增、撤销、更名、评级变更等
    major_name TEXT, -- 专业名称
    major_code TEXT, -- 专业代码
    old_level TEXT, -- 原等级
    new_level TEXT, -- 新等级
    old_name TEXT, -- 原名称
    new_name TEXT, -- 新名称
    notes TEXT, -- 备注说明
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    FOREIGN KEY (major_id) REFERENCES advantage_majors(id) ON DELETE SET NULL
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_majors_history_university ON advantage_majors_history(university_id);
CREATE INDEX IF NOT EXISTS idx_majors_history_major ON advantage_majors_history(major_id);
CREATE INDEX IF NOT EXISTS idx_majors_history_year ON advantage_majors_history(event_year);

-- ====================================
-- 6. 当前部委直属表
-- ====================================
CREATE TABLE IF NOT EXISTS current_ministry_affiliation (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    university_id INTEGER NOT NULL UNIQUE, -- 关联大学ID
    ministry_name TEXT, -- 当前隶属部委
    affiliation_type TEXT, -- 隶属类型：直属、共建
    start_date TEXT, -- 开始时间 (YYYY-MM-DD)
    notes TEXT, -- 备注说明
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE
);

-- 创建索引
CREATE INDEX IF NOT EXISTS idx_current_ministry_university ON current_ministry_affiliation(university_id);
