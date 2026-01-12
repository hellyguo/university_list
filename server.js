const express = require('express');
const path = require('path');
const fs = require('fs');

const app = express();
const PORT = 3000;

// 静态文件目录
app.use(express.static(path.join(__dirname, 'views')));

// 首页 - 返回列表HTML
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'views', 'list.html'));
});

// 大学详情页 - 返回详情HTML
app.get('/university/:id', (req, res) => {
    res.sendFile(path.join(__dirname, 'views', 'detail.html'));
});

// API: 获取所有大学列表
app.get('/api/universities', (req, res) => {
    const db = require('./db');
    db.getAllUniversities()
        .then(universities => {
            res.json({
                success: true,
                data: universities,
                total: universities.length,
                total985: universities.filter(u => u.is_985 === '是').length,
                total211: universities.filter(u => u.is_211 === '是').length
            });
        })
        .catch(error => {
            console.error('获取大学列表失败:', error);
            res.status(500).json({ success: false, error: error.message });
        });
});

// API: 获取大学详情
app.get('/api/university/:id', (req, res) => {
    const db = require('./db');
    const universityId = req.params.id;

    db.getUniversityDetail(universityId)
        .then(university => {
            if (!university.info) {
                res.status(404).json({ success: false, error: '未找到该大学' });
                return;
            }
            res.json({ success: true, data: university });
        })
        .catch(error => {
            console.error('获取大学详情失败:', error);
            res.status(500).json({ success: false, error: error.message });
        });
});

// 启动服务器
app.listen(PORT, () => {
    console.log(`服务器运行在 http://localhost:${PORT}`);
    console.log('API接口:');
    console.log(`  GET / - 大学列表页面`);
    console.log(`  GET /university/:id - 大学详情页面`);
    console.log(`  GET /api/universities - 获取大学列表API`);
    console.log(`  GET /api/university/:id - 获取大学详情API`);
});

// 优雅关闭
process.on('SIGINT', () => {
    console.log('\n正在关闭服务器...');
    const db = require('./db');
    db.db.close(() => {
        console.log('数据库连接已关闭');
        process.exit(0);
    });
});
