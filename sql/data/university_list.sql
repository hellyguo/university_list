-- ====================================
-- 大学历史数据库 - 数据库初始化脚本
-- ====================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS university_history DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

USE university_history;

-- ====================================
-- 1. 大学基础信息表
-- ====================================
CREATE TABLE IF NOT EXISTS universities (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL COMMENT '大学名称',
    is_985 BOOLEAN DEFAULT FALSE COMMENT '是否为985工程大学',
    is_211 BOOLEAN DEFAULT FALSE COMMENT '是否为211工程大学',
    province VARCHAR(20) COMMENT '所在省份',
    city VARCHAR(30) COMMENT '所在城市',
    founded_year INT COMMENT '建校年份',
    website VARCHAR(200) COMMENT '官网地址',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_universities_name (name),
    INDEX idx_universities_province (province),
    INDEX idx_universities_985 (is_985),
    INDEX idx_universities_211 (is_211)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='大学基础信息表';

-- ====================================
-- 2. 历史沿革表
-- ====================================
CREATE TABLE IF NOT EXISTS university_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    university_id INT NOT NULL COMMENT '关联大学ID',
    event_year INT NOT NULL COMMENT '事件发生年份',
    event_type VARCHAR(50) COMMENT '事件类型：更名、合并、迁址、隶属变更等',
    event_description TEXT COMMENT '事件详细描述',
    old_name VARCHAR(100) COMMENT '原名称',
    new_name VARCHAR(100) COMMENT '新名称',
    before_ministry VARCHAR(50) COMMENT '变更前隶属部委',
    after_ministry VARCHAR(50) COMMENT '变更后隶属部委',
    before_location VARCHAR(50) COMMENT '变更前所在地',
    after_location VARCHAR(50) COMMENT '变更后所在地',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    INDEX idx_history_university (university_id),
    INDEX idx_history_year (event_year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='大学历史沿革表';

-- ====================================
-- 3. 部委直属历史表
-- ====================================
CREATE TABLE IF NOT EXISTS ministry_affiliation_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    university_id INT NOT NULL COMMENT '关联大学ID',
    ministry_name VARCHAR(50) NOT NULL COMMENT '部委名称',
    affiliation_type VARCHAR(20) COMMENT '隶属类型：直属、共建',
    start_date DATE COMMENT '开始时间',
    end_date DATE COMMENT '结束时间',
    notes TEXT COMMENT '备注说明',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    INDEX idx_ministry_university (university_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='部委直属历史表';

-- ====================================
-- 4. 优势专业表
-- ====================================
CREATE TABLE IF NOT EXISTS advantage_majors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    university_id INT NOT NULL COMMENT '关联大学ID',
    major_name VARCHAR(100) NOT NULL COMMENT '专业名称',
    major_code VARCHAR(20) COMMENT '专业代码',
    major_level VARCHAR(20) COMMENT '专业等级：国家级重点、省部级重点、特色专业等',
    discipline_category VARCHAR(50) COMMENT '学科门类：理学、工学、医学等',
    evaluation_ranking VARCHAR(50) COMMENT '评估排名',
    notes TEXT COMMENT '补充说明',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    INDEX idx_majors_university (university_id),
    INDEX idx_majors_level (major_level)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='优势专业表';

-- ====================================
-- 5. 优势专业历史表
-- ====================================
CREATE TABLE IF NOT EXISTS advantage_majors_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    university_id INT NOT NULL COMMENT '关联大学ID',
    major_id INT COMMENT '关联优势专业ID',
    event_year INT NOT NULL COMMENT '事件发生年份',
    event_type VARCHAR(50) COMMENT '事件类型：新增、撤销、更名、评级变更等',
    major_name VARCHAR(100) COMMENT '专业名称',
    major_code VARCHAR(20) COMMENT '专业代码',
    old_level VARCHAR(20) COMMENT '原等级',
    new_level VARCHAR(20) COMMENT '新等级',
    old_name VARCHAR(100) COMMENT '原名称',
    new_name VARCHAR(100) COMMENT '新名称',
    notes TEXT COMMENT '备注说明',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    FOREIGN KEY (major_id) REFERENCES advantage_majors(id) ON DELETE SET NULL,
    INDEX idx_majors_history_university (university_id),
    INDEX idx_majors_history_major (major_id),
    INDEX idx_majors_history_year (event_year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='优势专业历史表';

-- ====================================
-- 6. 当前部委直属表
-- ====================================
CREATE TABLE IF NOT EXISTS current_ministry_affiliation (
    id INT PRIMARY KEY AUTO_INCREMENT,
    university_id INT NOT NULL UNIQUE COMMENT '关联大学ID',
    ministry_name VARCHAR(50) COMMENT '当前隶属部委',
    affiliation_type VARCHAR(20) COMMENT '隶属类型：直属、共建',
    start_date DATE COMMENT '开始时间',
    notes TEXT COMMENT '备注说明',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (university_id) REFERENCES universities(id) ON DELETE CASCADE,
    INDEX idx_current_ministry_university (university_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='当前部委直属表';

-- ====================================
-- 数据库说明
-- ====================================
/*
表关系说明：

1. universities (大学基础信息表)
   - 主表，存储大学基本信息

2. university_history (历史沿革表)
   - 记录大学的历史变更，包括更名、合并、迁址等
   - 通过 university_id 关联到 universities 表

3. ministry_affiliation_history (部委直属历史表)
   - 记录大学历史上隶属部委的变化
   - 通过 university_id 关联到 universities 表

4. advantage_majors (优势专业表)
   - 存储大学当前的优势专业信息
   - 通过 university_id 关联到 universities 表

5. advantage_majors_history (优势专业历史表)
   - 记录优势专业的变化历史（新增、撤销、更名、评级变更等）
   - 通过 university_id 关联到 universities 表
   - 通过 major_id 关联到 advantage_majors 表

6. current_ministry_affiliation (当前部委直属表)
   - 存储大学当前的部委隶属信息
   - 通过 university_id 关联到 universities 表（一对一关系）

使用说明：

1. 首先在 universities 表中插入大学基础信息
2. 如有部委直属信息，插入 current_ministry_affiliation 表
3. 如有优势专业，插入 advantage_majors 表
4. 历史变化信息分别插入对应的 history 表中

查询示例：

-- 查询某所大学的历史沿革
SELECT * FROM university_history
WHERE university_id = 1
ORDER BY event_year ASC;

-- 查询某所大学的部委直属历史
SELECT * FROM ministry_affiliation_history
WHERE university_id = 1
ORDER BY start_date ASC;

-- 查询某所大学当前的优势专业
SELECT u.name, am.major_name, am.major_level, am.discipline_category
FROM universities u
JOIN advantage_majors am ON u.id = am.university_id
WHERE u.id = 1;

-- 查询某所大学优势专业的变化历史
SELECT * FROM advantage_majors_history
WHERE university_id = 1
ORDER BY event_year ASC;

-- 查询所有985大学及其当前部委隶属
SELECT u.name, u.province, cma.ministry_name, cma.affiliation_type
FROM universities u
LEFT JOIN current_ministry_affiliation cma ON u.id = cma.university_id
WHERE u.is_985 = TRUE;
*/
