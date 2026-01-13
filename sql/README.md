# 大学历史数据库 - SQL脚本归档

本目录包含所有数据库相关的SQL脚本文件，按统一的命名规范整理。

## 目录结构

```
sql/
├── schema/                                       # 📊 表结构定义目录
│   ├── create_table_universities.sql            # 大学基础表结构
│   └── create_table_living_info.sql              # 生活信息表结构
│
├── data/                                         # 📝 数据插入脚本目录
│   ├── insert_table_universities_985.sql         # 985工程大学数据
│   ├── insert_table_universities_211.sql         # 211工程大学数据
│   ├── insert_table_advantage_majors.sql         # 优势专业数据
│   ├── insert_table_ministry_affiliation_history.sql   # 部委直属历史
│   ├── insert_table_current_ministry_affiliation.sql   # 当前部委隶属
│   ├── insert_table_university_history.sql        # 历史沿革
│   ├── insert_table_city_living_cost.sql         # 城市生活成本
│   ├── insert_table_accommodation.sql             # 住宿条件数据
│   ├── export_table_city_living_cost.sql         # 生活成本数据导出
│   ├── export_table_accommodation.sql             # 住宿条件数据导出
│   └── university_list.sql                      # 大学列表查询
│
├── README.md                                     # 📖 本文档
└── ../install.sh                                 # 🚀 快速安装脚本
```

## 命名规范

### 📊 Schema 文件命名
格式：`create_table_[表名].sql`

| 文件名 | 说明 | 表名 |
|--------|------|------|
| `create_table_universities.sql` | 大学基础表结构 | universities |
| `create_table_living_info.sql` | 生活信息表结构 | city_living_cost, accommodation |

### 📝 Insert 文件命名
格式：`insert_table_[表名].sql`

| 文件名 | 说明 | 表名 |
|--------|------|------|
| `insert_table_universities_985.sql` | 985工程大学 | universities |
| `insert_table_universities_211.sql` | 211工程大学 | universities |
| `insert_table_advantage_majors.sql` | 优势专业 | advantage_majors |
| `insert_table_ministry_affiliation_history.sql` | 部委直属历史 | ministry_affiliation_history |
| `insert_table_current_ministry_affiliation.sql` | 当前部委隶属 | current_ministry_affiliation |
| `insert_table_university_history.sql` | 历史沿革 | university_history |
| `insert_table_city_living_cost.sql` | 城市生活成本 | city_living_cost |
| `insert_table_accommodation.sql` | 住宿条件 | accommodation |

### 📦 Export 文件命名
格式：`export_table_[表名].sql`

| 文件名 | 说明 | 表名 |
|--------|------|------|
| `export_table_city_living_cost.sql` | 生活成本导出 | city_living_cost |
| `export_table_accommodation.sql` | 住宿条件导出 | accommodation |

## 文件说明

### 📁 schema/ 目录 - 数据库表结构

#### 1. create_table_universities.sql (122行, 5.2KB)
**大学基础表结构定义**

包含以下表的完整结构：
- `universities` - 大学基础信息表
- `university_history` - 历史沿革
- `ministry_affiliation_history` - 部委直属历史
- `advantage_majors` - 优势专业
- `advantage_majors_history` - 优势专业历史
- `current_ministry_affiliation` - 当前部委隶属

**使用方法：**
```bash
sqlite3 university.db < sql/schema/create_table_universities.sql
```

#### 2. create_table_living_info.sql (38行, 1.8KB)
**生活信息表结构定义**

包含以下表的完整结构：
- `city_living_cost` - 城市生活成本
- `accommodation` - 学校住宿条件

**使用方法：**
```bash
sqlite3 university.db < sql/schema/create_table_living_info.sql
```

### 📁 data/ 目录 - 数据插入脚本

#### 🏫 大学基础数据

##### 1. insert_table_universities_985.sql (76行, 2.3KB)
**985工程大学数据**

- 插入39所985工程大学基础信息
- 包含：名称、省份、城市、985/211标识

##### 2. insert_table_universities_211.sql (133行, 4.2KB)
**211工程大学数据**

- 插入73所非985的211工程大学基础信息
- 与985大学合并共109所211工程大学

#### 🎓 专业信息数据

##### 3. insert_table_advantage_majors.sql (218行, 14KB)
**优势专业数据**

- 基于2026年第四轮学科评估结果
- 包含159条优势专业记录
- 涵盖A+、A、A-等级
- 包括：专业名称、等级、学科门类、评估排名、专业代码

##### 4. university_list.sql (190行, 8.3KB)
**大学列表查询脚本**

- 查询所有大学的基本信息
- 可用于快速查看大学概况

#### 🏛️ 部委隶属数据

##### 5. insert_table_ministry_affiliation_history.sql (193行, 11KB)
**部委直属历史数据**

- 记录各大学历史上部委隶属关系变化
- 99条历史记录
- 包含：部委名称、隶属类型、起止时间、备注

##### 6. insert_table_current_ministry_affiliation.sql (123行, 7.0KB)
**当前部委隶属信息**

- 记录各大学当前的部委隶属关系
- 102条记录
- 包含：教育部、工信部、中科院等各部委

#### 📜 历史沿革

##### 7. insert_table_university_history.sql (108行, 11KB)
**大学历史沿革数据**

- 记录15所重点大学的历史沿革
- 79条历史记录
- 包含：建校、更名、合并、迁址、院系调整、隶属变更等事件

#### 💰 生活信息数据

##### 8. insert_table_city_living_cost.sql (200行, 11KB)
**城市生活成本数据**

- 包含主要城市的生活成本信息
- 重点城市数据：
  - 北京：高成本，¥4,500/月租金，¥3,500/月生活费
  - 上海：高成本，¥4,800/月租金，¥3,800/月生活费
  - 广州：高成本，¥3,800/月租金，¥3,200/月生活费
  - 深圳：高成本，¥4,000/月租金，¥3,400/月生活费
  - 南京：中高成本，¥3,000/月租金，¥2,600/月生活费
  - 厦门：中高成本，¥2,800/月租金，¥2,600/月生活费
  - 杭州：中高成本，¥3,200/月租金，¥2,800/月生活费
  - 福州：中等成本，¥2,100/月租金，¥2,200/月生活费

##### 9. insert_table_accommodation.sql (178行, 16KB)
**学校住宿条件数据**

- 109所大学的住宿条件完整数据
- 重点信息：
  - 宿舍类型（4人间、6人间为主）
  - **空调配备情况**（大部分学校有空调）
  - 独立卫浴、阳台、热水器等设施
  - 宿舍面积、年住宿费
  - 985大学：¥1,200/年
  - 211大学：¥1,000/年

#### 📦 数据导出文件

##### 10. export_table_city_living_cost.sql (21行, 1.4KB)
**城市生活成本数据导出**

- 完整的表结构 + 数据导出
- 可直接用于创建表并导入数据
- 包含8个城市的生活成本数据

##### 11. export_table_accommodation.sql (137行, 19KB)
**住宿条件数据导出**

- 完整的表结构 + 数据导出
- 可直接用于创建表并导入数据
- 包含109所大学的住宿条件数据

## 数据统计

### 大学信息
- **大学总数**: 109所
- **985工程大学**: 39所
- **211工程大学**: 109所
- **涵盖省份**: 全国31个省级行政区

### 专业信息
- **优势专业总数**: 159条
- **A+学科**: 7个（主要分布在清华、北大、浙大等）
- **A学科**: 若干
- **A-学科**: 若干

### 部委隶属
- **部委直属历史记录**: 99条
- **当前部委隶属记录**: 102条
- **主要部委**:
  - 教育部：最多直属高校
  - 工信部：北航、北理工、哈工大、西工大、电子科大
  - 中科院：中国科学技术大学
  - 国家民委：中央民族大学
  - 中央统战部：暨南大学
  - 中央军委：国防科大、第二军医大、第四军医大

### 历史沿革
- **历史沿革记录**: 79条
- **涵盖大学**: 15所重点大学
- **事件类型**: 建校、更名、合并、迁址、院系调整、隶属变更

### 生活信息
- **城市生活成本**: 8个城市
  - 高成本城市：北京、上海、广州、深圳
  - 中高成本城市：南京、厦门、杭州
  - 中等成本城市：福州
- **住宿条件记录**: 109所大学
  - **空调配备率**: 绝大多数学校配备
  - **独立卫浴**: 大部分4人间配备
  - **宿舍类型**: 以4人间为主，部分6人间

## 使用方法

### 方式一：使用快速安装脚本（推荐）

```bash
# 一键安装
./install.sh
```

### 方式二：手动安装

```bash
# 1. 创建表结构
sqlite3 university.db < sql/schema/create_table_universities.sql
sqlite3 university.db < sql/schema/create_table_living_info.sql

# 2. 导入数据（按顺序）
# 基础数据
sqlite3 university.db < sql/data/insert_table_universities_985.sql
sqlite3 university.db < sql/data/insert_table_universities_211.sql

# 专业信息
sqlite3 university.db < sql/data/insert_table_advantage_majors.sql

# 部委隶属
sqlite3 university.db < sql/data/insert_table_ministry_affiliation_history.sql
sqlite3 university.db < sql/data/insert_table_current_ministry_affiliation.sql

# 历史沿革
sqlite3 university.db < sql/data/insert_table_university_history.sql

# 生活信息
sqlite3 university.db < sql/data/insert_table_city_living_cost.sql
sqlite3 university.db < sql/data/insert_table_accommodation.sql
```

### 方式三：使用导出的完整数据

```bash
# 直接导入包含表结构和数据的完整文件
sqlite3 university.db < sql/data/export_table_city_living_cost.sql
sqlite3 university.db < sql/data/export_table_accommodation.sql
```

## 文件统计

| 目录 | 文件数 | 总行数 | 总大小 |
|------|--------|--------|--------|
| schema/ | 2 | 160 | 7.0KB |
| data/ | 12 | 1,577 | 127KB |
| **总计** | **14** | **1,737** | **134KB** |

### 按类型统计

| 类型 | 文件数 | 总行数 |
|------|--------|--------|
| create_table | 2 | 160 |
| insert_table | 9 | 1,389 |
| export_table | 2 | 158 |
| 其他 | 1 | 190 |
| **总计** | **14** | **1,897** |

## 命名规范总结

### Create 文件
- 前缀：`create_table_`
- 用途：定义表结构
- 位置：`schema/` 目录

### Insert 文件
- 前缀：`insert_table_`
- 用途：插入数据
- 位置：`data/` 目录

### Export 文件
- 前缀：`export_table_`
- 用途：导出完整数据（结构+数据）
- 位置：`data/` 目录

### 其他文件
- 无前缀
- 用途：查询脚本、临时文件等
- 位置：`data/` 目录

## 主要城市生活成本对比

| 城市 | 省份 | 成本等级 | 平均租金 | 平均餐费 | 月均生活费 | 大学数量 |
|------|------|----------|----------|----------|------------|----------|
| 上海 | 上海 | 高 | ¥4,800/月 | ¥38/餐 | ¥3,800/月 | 10 |
| 北京 | 北京 | 高 | ¥4,500/月 | ¥35/餐 | ¥3,500/月 | 25 |
| 深圳 | 广东 | 高 | ¥4,000/月 | ¥35/餐 | ¥3,400/月 | 0 |
| 广州 | 广东 | 高 | ¥3,800/月 | ¥32/餐 | ¥3,200/月 | 4 |
| 南京 | 江苏 | 中高 | ¥3,000/月 | ¥28/餐 | ¥2,600/月 | 8 |
| 杭州 | 浙江 | 中高 | ¥3,200/月 | ¥30/餐 | ¥2,800/月 | 1 |
| 厦门 | 福建 | 中高 | ¥2,800/月 | ¥28/餐 | ¥2,600/月 | 1 |
| 福州 | 福建 | 中 | ¥2,100/月 | ¥24/餐 | ¥2,200/月 | 1 |

## 住宿条件统计

- **空调覆盖率**: 绝大多数学校配备空调（4人间为主）
- **宿舍类型**: 以4人间为主，部分学校有6人间
- **住宿费用**:
  - 985大学: 约¥1,200/年
  - 211大学: 约¥1,000/年
- **独立卫浴**: 大部分4人间配备独立卫浴

## 数据特点

### 1. 完整性
- 包含所有985/211大学的基本信息
- 涵盖教育部、工信部、中科院等主要部委的直属信息
- 覆盖全国31个省份的大学分布

### 2. 历史性
- 详细的部委隶属历史记录
- 重点大学的历史沿革信息
- 优势专业的历史变化

### 3. 专业性
- 基于第四轮学科评估的优势专业数据
- 详细的学科门类和评估排名
- 专业代码等标准化信息

### 4. 实用性
- 城市生活成本数据（租金、餐费、生活费）
- 详细的住宿条件信息（空调、独立卫浴、费用等）
- 便于学生和家长参考

### 5. 可扩展性
- 标准化的表结构设计
- 支持外键关联
- 预留扩展字段空间

## 数据来源

- **大学基本信息**: 教育部官方网站
- **985/211名单**: 教育部公布的正式名单
- **部委隶属信息**: 各部委官方网站
- **优势专业**: 第四轮学科评估结果（2026年）
- **生活成本**: 各城市统计局、房产网站
- **住宿条件**: 各高校官方网站、招生简章

## 更新记录

### 2026-01-13
- ✅ 统一文件命名为 `create_table_xxx` 和 `insert_table_xxx` 格式
- ✅ 分离表结构和数据文件到不同目录
- ✅ 添加 `export_table_xxx` 导出文件
- ✅ 清理冗余的历史文件
- ✅ 更新README文档，完善命名规范说明

### 2026-01-12
- ✅ 创建基础表结构
- ✅ 导入985/211大学数据
- ✅ 导入部委隶属历史数据
- ✅ 导入优势专业数据
- ✅ 导入历史沿革数据
- ✅ 创建生活信息表结构
- ✅ 导入生活成本和住宿条件数据

## 注意事项

1. **数据准确性**: 本数据基于2026年信息，部分数据可能随时间变化
2. **数据完整性**: 部分大学的历史沿革和优势专业数据可能不完整
3. **数据来源**: 生活成本数据仅供参考，实际费用可能因个人情况而异
4. **数据更新**: 建议定期更新以保持数据时效性
5. **数据备份**: 建议定期备份数据库文件
6. **命名规范**: 新增文件请遵循统一的命名规范

## 技术支持

如有问题或建议，请联系：
- 数据库问题：查看SQL脚本语法
- 数据准确性：参考官方来源
- 功能需求：提交issue或pull request

## 许可证

本数据库仅供学习参考使用，请勿用于商业用途。
