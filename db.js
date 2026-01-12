const sqlite3 = require('sqlite3').verbose();
const path = require('path');

const dbPath = path.join(__dirname, 'university.db');

// 创建数据库连接
const db = new sqlite3.Database(dbPath, (err) => {
    if (err) {
        console.error('数据库连接失败:', err.message);
    } else {
        console.log('已连接到SQLite数据库');
    }
});

// 封装数据库查询为Promise
function query(sql, params = []) {
    return new Promise((resolve, reject) => {
        db.all(sql, params, (err, rows) => {
            if (err) {
                reject(err);
            } else {
                resolve(rows);
            }
        });
    });
}

// 封装单条查询为Promise
function get(sql, params = []) {
    return new Promise((resolve, reject) => {
        db.get(sql, params, (err, row) => {
            if (err) {
                reject(err);
            } else {
                resolve(row);
            }
        });
    });
}

// 获取所有大学列表
async function getAllUniversities() {
    const sql = `
        SELECT
            id,
            name,
            province,
            city,
            founded_year,
            CASE WHEN is_985 = 1 THEN '是' ELSE '否' END as is_985,
            CASE WHEN is_211 = 1 THEN '是' ELSE '否' END as is_211
        FROM universities
        ORDER BY province, name
    `;
    return await query(sql);
}

// 获取大学基本信息
async function getUniversityInfo(universityId) {
    const sql = `
        SELECT
            id,
            name,
            province,
            city,
            founded_year,
            CASE WHEN is_985 = 1 THEN '是' ELSE '否' END as is_985,
            CASE WHEN is_211 = 1 THEN '是' ELSE '否' END as is_211,
            website
        FROM universities
        WHERE id = ?
    `;
    return await get(sql, [universityId]);
}

// 获取大学当前部委隶属信息
async function getMinistryAffiliation(universityId) {
    const sql = `
        SELECT
            ministry_name,
            affiliation_type,
            start_date,
            notes
        FROM current_ministry_affiliation
        WHERE university_id = ?
    `;
    return await get(sql, [universityId]);
}

// 获取大学优势专业
async function getAdvantageMajors(universityId) {
    const sql = `
        SELECT
            major_name,
            major_level,
            discipline_category,
            evaluation_ranking,
            major_code,
            notes
        FROM advantage_majors
        WHERE university_id = ?
        ORDER BY major_level, major_name
    `;
    return await query(sql, [universityId]);
}

// 获取大学历史沿革
async function getUniversityHistory(universityId) {
    const sql = `
        SELECT
            event_year,
            event_type,
            old_name,
            new_name,
            before_ministry,
            after_ministry,
            before_location,
            after_location
        FROM university_history
        WHERE university_id = ?
        ORDER BY event_year
    `;
    return await query(sql, [universityId]);
}

// 获取大学部委直属历史
async function getMinistryHistory(universityId) {
    const sql = `
        SELECT
            ministry_name,
            affiliation_type,
            start_date,
            end_date,
            notes
        FROM ministry_affiliation_history
        WHERE university_id = ?
        ORDER BY start_date
    `;
    return await query(sql, [universityId]);
}

// 获取完整大学信息
async function getUniversityDetail(universityId) {
    const [info, ministry, majors, history, ministryHistory] = await Promise.all([
        getUniversityInfo(universityId),
        getMinistryAffiliation(universityId),
        getAdvantageMajors(universityId),
        getUniversityHistory(universityId),
        getMinistryHistory(universityId)
    ]);

    return {
        info,
        ministry,
        majors,
        history,
        ministryHistory
    };
}

module.exports = {
    db,
    query,
    get,
    getAllUniversities,
    getUniversityInfo,
    getMinistryAffiliation,
    getAdvantageMajors,
    getUniversityHistory,
    getMinistryHistory,
    getUniversityDetail
};
