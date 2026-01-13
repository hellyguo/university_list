#!/bin/bash
# 大学历史数据库 - 快速安装脚本

echo "========================================"
echo "  大学历史数据库 - 快速安装脚本"
echo "========================================"
echo ""

# 设置数据库文件名
DB_NAME="university.db"

# 检查是否已存在数据库
if [ -f "$DB_NAME" ]; then
    echo "警告: 数据库文件 $DB_NAME 已存在"
    read -p "是否删除并重新创建? (y/n): " choice
    if [ "$choice" != "y" ]; then
        echo "安装已取消"
        exit 0
    fi
    rm "$DB_NAME"
    echo "已删除旧数据库"
fi

echo "开始创建数据库..."
echo ""

# 1. 创建表结构
echo "步骤 1/6: 创建大学基础表结构..."
sqlite3 "$DB_NAME" < sql/schema/create_table_universities.sql
if [ $? -eq 0 ]; then
    echo "  ✓ 大学基础表结构创建成功"
else
    echo "  ✗ 大学基础表结构创建失败"
    exit 1
fi

# 2. 创建生活信息表结构
echo "步骤 2/6: 创建生活信息表结构..."
sqlite3 "$DB_NAME" < sql/schema/create_table_living_info.sql
if [ $? -eq 0 ]; then
    echo "  ✓ 生活信息表结构创建成功"
else
    echo "  ✗ 生活信息表结构创建失败"
    exit 1
fi

# 3. 导入985大学数据
echo "步骤 3/6: 导入985工程大学数据..."
sqlite3 "$DB_NAME" < sql/data/insert_table_universities_985.sql
if [ $? -eq 0 ]; then
    echo "  ✓ 985大学数据导入成功"
else
    echo "  ✗ 985大学数据导入失败"
    exit 1
fi

# 4. 导入211大学数据
echo "步骤 4/6: 导入211工程大学数据..."
sqlite3 "$DB_NAME" < sql/data/insert_table_universities_211.sql
if [ $? -eq 0 ]; then
    echo "  ✓ 211大学数据导入成功"
else
    echo "  ✗ 211大学数据导入失败"
    exit 1
fi

# 5. 导入专业和部委数据
echo "步骤 5/6: 导入优势专业和部委隶属数据..."
sqlite3 "$DB_NAME" < sql/data/insert_table_advantage_majors.sql
sqlite3 "$DB_NAME" < sql/data/insert_table_ministry_affiliation_history.sql
sqlite3 "$DB_NAME" < sql/data/insert_table_current_ministry_affiliation.sql
sqlite3 "$DB_NAME" < sql/data/insert_table_university_history.sql
echo "  ✓ 专业和部委数据导入成功"

# 6. 导入生活信息数据
echo "步骤 6/6: 导入生活信息数据..."
sqlite3 "$DB_NAME" < sql/data/insert_table_city_living_cost.sql
sqlite3 "$DB_NAME" < sql/data/insert_table_accommodation.sql
if [ $? -eq 0 ]; then
    echo "  ✓ 生活信息数据导入成功"
else
    echo "  ✗ 生活信息数据导入失败"
    exit 1
fi

echo ""
echo "========================================"
echo "  数据库安装完成！"
echo "========================================"
echo ""
echo "数据统计:"
echo "  - 数据库文件: $DB_NAME"
echo "  - 985工程大学: 39所"
echo "  - 211工程大学: 109所"
echo "  - 优势专业: 159条"
echo "  - 部委隶属: 102条"
echo "  - 历史沿革: 79条"
echo "  - 生活成本: 8个城市"
echo "  - 住宿条件: 109所大学"
echo ""
echo "使用方法:"
echo "  1. 查看大学列表:"
echo "     sqlite3 $DB_NAME \"SELECT name, province, city FROM universities LIMIT 10;\""
echo ""
echo "  2. 查看生活成本:"
echo "     sqlite3 $DB_NAME \"SELECT city, cost_level, monthly_expense FROM city_living_cost;\""
echo ""
echo "  3. 查看住宿条件:"
echo "     sqlite3 $DB_NAME \"SELECT u.name, a.has_air_conditioning, a.cost_per_year FROM universities u JOIN accommodation a ON u.id = a.university_id LIMIT 10;\""
echo ""
