PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS users (
 id TEXT PRIMARY KEY, username TEXT NOT NULL, username_lc TEXT NOT NULL UNIQUE,
 salt TEXT NOT NULL, password_hash TEXT NOT NULL, role TEXT NOT NULL DEFAULT 'user',
 points INTEGER NOT NULL DEFAULT 0, plays INTEGER NOT NULL DEFAULT 0, best INTEGER NOT NULL DEFAULT 0,
 created TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS sessions (
 token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 expires_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS sessions_expiry_idx ON sessions(expires_at);
CREATE TABLE IF NOT EXISTS notices (
 id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, body TEXT NOT NULL, created TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS inquiries (
 id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), username TEXT NOT NULL,
 topic TEXT NOT NULL, title TEXT NOT NULL, message TEXT NOT NULL, email TEXT NOT NULL DEFAULT '',
 status TEXT NOT NULL DEFAULT '접수', reply TEXT NOT NULL DEFAULT '', created TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS inquiries_user_idx ON inquiries(user_id,created);
CREATE TABLE IF NOT EXISTS score_history (
 id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id), username TEXT NOT NULL,
 game TEXT NOT NULL, score INTEGER NOT NULL, created TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS score_user_idx ON score_history(user_id,created);
INSERT INTO notices(title,body,created)
SELECT 'TROKANI Gaming 오픈 안내','TROKANI Gaming에 오신 것을 환영합니다. 공지사항을 확인해 주세요.',datetime('now')
WHERE NOT EXISTS (SELECT 1 FROM notices);
