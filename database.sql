-- 拾光計畫資料庫結構（SQLite）
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS activities (
    id INTEGER PRIMARY KEY,
    category_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    place TEXT NOT NULL,
    event_date TEXT,
    duration TEXT,
    description TEXT NOT NULL,
    tag TEXT,
    emoji TEXT DEFAULT '✨',
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE IF NOT EXISTS favorites (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    visitor_key TEXT NOT NULL,
    activity_id INTEGER NOT NULL,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(visitor_key, activity_id),
    FOREIGN KEY (activity_id) REFERENCES activities(id) ON DELETE CASCADE
);

INSERT OR IGNORE INTO categories (name) VALUES
('展覽藝文'), ('戶外散步'), ('美食探索'), ('學習充電');

-- 範例活動資料；正式部署時可由 data.json 匯入。
INSERT OR IGNORE INTO activities
(id, category_id, title, place, event_date, duration, description, tag, emoji)
VALUES
(1, 1, '週末美術館散策', '城市藝文中心', '週六・13:30', '約 2 小時', '放慢腳步，看看不同創作者如何用作品說故事。', '靈感補給', '🎨'),
(2, 2, '河岸夕陽散步', '河濱步道', '週日・16:40', '約 1 小時', '沿著河岸走走，在黃昏時替一週留下溫柔句點。', '放鬆一下', '🌇'),
(3, 3, '巷弄咖啡店巡禮', '老城區巷弄', '不限時間', '約 1.5 小時', '找一間喜歡的小店，試試平常不會點的飲品。', '味蕾探險', '☕'),
(4, 4, '一小時新技能', '家中／圖書館', '平日晚上', '約 1 小時', '挑一個有興趣的小主題，完成一段短短的自主學習。', '成長日常', '📚'),
(5, 2, '城市街角攝影', '市區街道', '週六・上午', '約 1.5 小時', '帶著手機觀察光影、招牌與日常裡的小細節。', '捕捉瞬間', '📷'),
(6, 1, '手作靈感工作坊', '共享創作空間', '週日・14:00', '約 2 小時', '用簡單材料動手做，讓腦中的點子有個形狀。', '動手創作', '🧶');
